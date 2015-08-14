From: "Thomas Strobel" <4ZKTUB6TEP74PYJOPWIR013S2AV29YUBW5F9ZH2F4D5UMJUJ6S@hash.domains>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] nixos nixup: add NixUP initialisation hooks
Date: Fri, 14 Aug 2015 12:40:11 +0000
Message-ID: <9250.patch.324ec9f48db1@nixpkgs.nixlore.dev>
In-Reply-To: <9250@nixpkgs.nixlore.dev>
References: <9250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9250/commits/324ec9f48db162ef119670ebec3e5415b797700f
X-GitHub-Login: ts468
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add the configuration option "config.nixup.enable" which integrates the
activation scripts of NixUP into the user login and session handling of NixOS,
and provides the "nixup-rebuild" tool for managing NixUP.
---
 nixos/modules/config/nixup.nix                |  71 ++
 nixos/modules/config/resource-manager.c       | 821 ++++++++++++++++++
 .../installer/tools/nixos-prepare-root.sh     |   1 +
 nixos/modules/installer/tools/tools.nix       |  13 +-
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/programs/environment.nix        |   6 +
 nixos/modules/programs/shell.nix              |  28 +
 nixos/modules/services/misc/nix-daemon.nix    |   2 +
 8 files changed, 942 insertions(+), 1 deletion(-)
 create mode 100644 nixos/modules/config/nixup.nix
 create mode 100644 nixos/modules/config/resource-manager.c

diff --git a/nixos/modules/config/nixup.nix b/nixos/modules/config/nixup.nix
new file mode 100644
index 000000000000..7c48db8b79b6
--- /dev/null
+++ b/nixos/modules/config/nixup.nix
@@ -0,0 +1,71 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  resource-manager = pkgs.stdenv.mkDerivation {
+    name = "resource-manager";
+    buildInputs = with pkgs; [ openssl attr libbsd ];
+    buildCommand = ''
+      mkdir -p $out/bin
+      gcc -O2 -Wall -lssl -lbsd -o $out/bin/resource-manager ${./resource-manager.c}
+    '';
+  };
+
+in
+
+{
+
+  options.nixup.enable = mkEnableOption "NixUP";
+
+  config = mkIf config.nixup.enable {
+    security.wrappers = {
+      resource-manager.source = "${resource-manager}/bin/resource-manager";
+    };
+
+    environment.systemPackages = [ config.system.build.nixup-rebuild resource-manager ];
+
+    environment.sessionVariables = {
+      NIXUP_USER_PROFILE_DIR = "/nix/var/nix/profiles/nixup/\${USER}";
+    };
+
+    security.pam.services =
+    let
+      sessionCommand = ''
+        PATH=${pkgs.coreutils}/bin:$PATH
+
+        # Set up the per-user profile.
+        NIXUP_USER_PROFILE_DIR=/nix/var/nix/profiles/nixup/$PAM_USER
+        if ! test -e $NIXUP_USER_PROFILE_DIR; then
+            mkdir -m 0755 -p $NIXUP_USER_PROFILE_DIR
+            chown $(id -u $PAM_USER):$(id -g $PAM_USER) $NIXUP_USER_PROFILE_DIR
+        fi
+
+        if test "$(stat --printf '%u' $NIXUP_USER_PROFILE_DIR)" != "$(id -u $PAM_USER)"; then
+            echo "WARNING: bad ownership on $NIXUP_USER_PROFILE_DIR" >&2
+        fi
+
+        # Set up the per-user gcroot.
+        NIXUP_USER_GCROOTS_DIR=/nix/var/nix/gcroots/nixup/$PAM_USER
+        if ! test -e $NIXUP_USER_GCROOTS_DIR; then
+            mkdir -m 0755 -p $NIXUP_USER_GCROOTS_DIR
+            chown $(id -u $PAM_USER):$(id -g $PAM_USER) $NIXUP_USER_GCROOTS_DIR
+        fi
+
+        if test "$(stat --printf '%u' $NIXUP_USER_GCROOTS_DIR)" != "$(id -u $PAM_USER)"; then
+            echo "WARNING: bad ownership on $NIXUP_USER_GCROOTS_DIR" >&2
+        fi
+
+        # Activate nixup user profile.
+        if test -e $NIXUP_USER_PROFILE_DIR/default/activate; then
+            ${pkgs.sudo}/bin/sudo -u $PAM_USER -H NIXUP_RUNTIME_DIR="/run/user/$(id -u $PAM_USER)/nixup" $NIXUP_USER_PROFILE_DIR/default/activate
+        fi
+      '';
+    in
+    {
+      systemd-user = { sessionCommands = sessionCommand; };
+    };
+
+  };
+
+}
diff --git a/nixos/modules/config/resource-manager.c b/nixos/modules/config/resource-manager.c
new file mode 100644
index 000000000000..19fd29315ad4
--- /dev/null
+++ b/nixos/modules/config/resource-manager.c
@@ -0,0 +1,821 @@
+#define _GNU_SOURCE
+#include <dirent.h>
+#include <errno.h>
+#include <unistd.h>
+#include <fcntl.h>
+#include <grp.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <stdnoreturn.h>
+#include <sys/stat.h>
+#include <sys/prctl.h>
+#include <sys/wait.h>
+#include <sys/types.h>
+#include <sys/xattr.h>
+#include <attr/xattr.h>
+#include <bsd/string.h>
+#include <openssl/md5.h>
+#include <ftw.h>
+
+
+
+/*
+ * Linux kernel patches to add  fsetxattrat, fgetxattrat, flistxattrat, fremovexattrat syscalls:
+ *
+ * https://lkml.org/lkml/2014/1/21/266
+ * https://lkml.org/lkml/2014/1/21/264
+ * https://lkml.org/lkml/2014/1/21/192
+ * https://lkml.org/lkml/2014/1/21/207
+ */
+
+#ifdef DEBUG
+#define DEBUG_TEST 1
+#else
+#define DEBUG_TEST 0
+#endif
+
+
+/*
+ * error handling helper functions
+ */
+
+#define RAISE(code) raise_((code), __FILE__, __LINE__)
+noreturn static inline void raise_(int code, const char *file, int line) {
+    fprintf (stderr, "%s:%d: unexpected error=%d (%s).\n", file, line, code, strerror(code));
+    abort();
+}
+
+#define ENFORCE(ret) enforce((ret), __FILE__, __LINE__)
+static inline int enforce(int ret, const char *file, int line) {
+    if (ret < 0) {
+        raise_(errno, file, line);
+    } else {
+        return ret;
+    }
+}
+
+#define debug_print(fmt, ...) do { if (DEBUG_TEST) fprintf(stderr, "%s:%d:%s(): " fmt, __FILE__, __LINE__, __func__, __VA_ARGS__); } while (0)
+
+
+//
+// global variables
+//
+#define OPEN_MAX 20
+
+#define H_STATIC 0
+#define H_VOLATILE 1
+
+static uid_t ruid, euid;
+static gid_t rgid, egid;
+
+static char target_old[PATH_MAX];
+static char target_new[PATH_MAX];
+static char home[PATH_MAX];
+
+
+
+
+//
+// symbolic link
+//
+
+static void symlink_md5_measure(int fd, char* hash) {
+    char buf[PATH_MAX];
+    ssize_t nbytes;
+
+    buf[PATH_MAX-1] = '\0';
+    nbytes = ENFORCE(readlinkat(fd, "", buf, PATH_MAX));
+
+    if (nbytes == PATH_MAX && buf[PATH_MAX-1] != '\0') {
+        RAISE(ENAMETOOLONG);
+    }
+
+    // Calculate MD5 hash of symlink target
+
+    MD5_CTX mdContext;
+    
+    MD5_Init (&mdContext);
+    MD5_Update (&mdContext, buf, nbytes);
+    MD5_Final ((unsigned char*)hash,&mdContext);
+}
+
+
+static void symlink_md5_update(const int fd, const char* path, const char* fn, int setvolatile) {
+    char hash[2*MD5_DIGEST_LENGTH];
+
+    if (setvolatile == H_STATIC) {
+        symlink_md5_measure(fd, hash);
+        MD5((unsigned char*)fn,strlen(fn),(unsigned char*)&hash[MD5_DIGEST_LENGTH]);
+
+
+        ENFORCE(seteuid(euid));
+        ENFORCE(setegid(egid));
+        // TODO: hope for fsetxattrat system call, and then use fd directly
+        ENFORCE(lsetxattr(path, "trusted.managed", hash, sizeof(char)*2*MD5_DIGEST_LENGTH, 0));
+        ENFORCE(setegid(rgid));
+        ENFORCE(seteuid(ruid));
+    } else {
+        MD5((unsigned char*)fn,strlen(fn),(unsigned char*)&hash[0]);
+
+        ENFORCE(seteuid(euid));
+        ENFORCE(setegid(egid));
+        // TODO: hope for fsetxattrat system call, and then use fd directly
+        ENFORCE(lsetxattr(path, "trusted.managed", hash, sizeof(char)*MD5_DIGEST_LENGTH, 0));
+        ENFORCE(setegid(rgid));
+        ENFORCE(seteuid(ruid));
+    }
+}
+
+
+static int symlink_md5_verify(const int fd, const char* path, const char* fn, int allowvolatile) {
+    char hash_attr[2*MD5_DIGEST_LENGTH];
+    char hash_file[2*MD5_DIGEST_LENGTH];
+    int size;
+
+
+    ENFORCE(seteuid(euid));
+    ENFORCE(setegid(egid));
+    // TODO: hope for fsetxattrat system call, and then use fd directly
+    size = ENFORCE(lgetxattr(path, "trusted.managed", hash_attr, sizeof(char)*2*MD5_DIGEST_LENGTH));
+    ENFORCE(setegid(rgid));
+    ENFORCE(seteuid(ruid));
+
+    debug_print("symlink verify: attr hash: `%i`:`%s`\n", size, hash_attr);
+
+    if (size == sizeof(char)*2*MD5_DIGEST_LENGTH) {
+        symlink_md5_measure(fd, hash_file);
+        MD5((unsigned char*)fn,strlen(fn),(unsigned char*)&hash_file[MD5_DIGEST_LENGTH]);
+
+        if (strncmp(hash_file, hash_attr, 2*MD5_DIGEST_LENGTH) == 0) {
+            return 1;
+        } else {
+            return 0;
+        }
+    } else if (allowvolatile == H_VOLATILE && size == sizeof(char)*MD5_DIGEST_LENGTH) {
+        MD5((unsigned char*)fn,strlen(fn),(unsigned char*)&hash_file[0]);
+        if (strncmp(hash_file, hash_attr, MD5_DIGEST_LENGTH) == 0) {
+            return 1;
+        } else {
+            return 0;
+        }
+    } else {
+        return 0;
+    };
+}
+
+
+
+//
+// regular file
+//
+
+static void file_md5_measure(int fd, char* hash) {
+    int fd_;
+
+    fd_ = ENFORCE(dup(fd));
+    FILE *inFile = fdopen (fd_, "rb");
+
+    if (inFile == NULL) {
+        RAISE(errno);
+    }
+
+    MD5_CTX mdContext;
+    unsigned char data[1024];
+    int bytes;
+
+    MD5_Init (&mdContext);
+    while ((bytes = fread (data, 1, 1024, inFile)) != 0)
+        MD5_Update (&mdContext, data, bytes);
+    if(ferror(inFile))
+        RAISE(ferror(inFile));
+    MD5_Final ((unsigned char*)hash,&mdContext);
+
+    ENFORCE(fclose(inFile)); // also closes fd_
+}
+
+
+static void file_md5_update(int fd, const char* fn, int setvolatile) {
+    char hash[2*MD5_DIGEST_LENGTH];
+
+
+    if (setvolatile == H_STATIC) {
+        file_md5_measure(fd, hash);
+        MD5((unsigned char*)fn,strlen(fn),(unsigned char*)&hash[MD5_DIGEST_LENGTH]);
+
+        ENFORCE(seteuid(euid));
+        ENFORCE(setegid(egid));
+        // TODO: hope for fsetxattrat system call, and then use fd directly
+        ENFORCE(fsetxattr(fd, "trusted.managed", hash, sizeof(char)*2*MD5_DIGEST_LENGTH, 0));
+        ENFORCE(setegid(rgid));
+        ENFORCE(seteuid(ruid));
+    } else {
+        MD5((unsigned char*)fn,strlen(fn),(unsigned char*)&hash[0]);
+
+        ENFORCE(seteuid(euid));
+        ENFORCE(setegid(egid));
+        // TODO: hope for fsetxattrat system call, and then use fd directly
+        ENFORCE(fsetxattr(fd, "trusted.managed", hash, sizeof(char)*MD5_DIGEST_LENGTH, 0));
+        ENFORCE(setegid(rgid));
+        ENFORCE(seteuid(ruid));
+    }
+}
+
+
+static int file_md5_verify(const int fd, const char* fn, int allowvolatile) {
+    char hash_attr[2*MD5_DIGEST_LENGTH];
+    char hash_file[2*MD5_DIGEST_LENGTH];
+    int size;
+
+    ENFORCE(seteuid(euid));
+    ENFORCE(setegid(egid));
+    size = ENFORCE(fgetxattr(fd, "trusted.managed", hash_attr, sizeof(char)*2*MD5_DIGEST_LENGTH));
+    ENFORCE(setegid(rgid));
+    ENFORCE(seteuid(ruid));
+
+    if (size == sizeof(char)*2*MD5_DIGEST_LENGTH) {
+        file_md5_measure(fd, hash_file);
+        MD5((unsigned char*)fn,strlen(fn),(unsigned char*)&hash_file[MD5_DIGEST_LENGTH]);
+
+        if (strncmp(hash_file, hash_attr, 2*MD5_DIGEST_LENGTH) == 0) {
+            return 1;
+        } else {
+            return 0;
+        }
+    } else if (allowvolatile == H_VOLATILE && size == sizeof(char)*MD5_DIGEST_LENGTH) {
+        MD5((unsigned char*)fn,strlen(fn),(unsigned char*)&hash_file[0]);
+        if (strncmp(hash_file, hash_attr, MD5_DIGEST_LENGTH) == 0) {
+            return 1;
+        } else {
+            return 0;
+        }
+    } else {
+        return 0;
+    };
+}
+
+
+static inline int fd_md5_exists(const int fd, const char* path) {
+    int err;
+    if (path == NULL) {
+        ENFORCE(seteuid(euid));
+        ENFORCE(setegid(egid));
+        err = fgetxattr(fd, "trusted.managed", NULL, 0);
+        ENFORCE(setegid(rgid));
+        ENFORCE(seteuid(ruid));
+    } else {
+        ENFORCE(seteuid(euid));
+        ENFORCE(setegid(egid));
+        // TODO: hope for fsetxattrat system call, and then use fd directly
+        err = lgetxattr(path, "trusted.managed", NULL, 0);
+        ENFORCE(setegid(rgid));
+        ENFORCE(seteuid(ruid));
+    }
+
+    if (err != -1)
+        return 1;
+    else if (errno == ENOATTR)
+        return 0;
+    else
+        RAISE(errno);
+}
+
+
+static inline int substr (const char* input, int offset, char* dest)
+{
+  int input_len = strlen (input);
+
+  if (offset > input_len)
+     return -1;
+
+  strncpy (dest, input + offset, input_len);
+  return 0;
+}
+
+
+static void create_filename(char* buffer, const char* directory, const char* subdirectory, const char* fn) {
+    // check for buffer overflow
+    if (strlen(directory) + strlen(subdirectory) + strlen(fn) + 1 > PATH_MAX)
+        RAISE(ENAMETOOLONG);
+    strcat(strcat(strcat(buffer, directory), subdirectory), fn);
+}
+
+ 
+static int dir_empty(int fd)
+{
+    struct dirent *ent;
+    int ret = 0;
+ 
+    int fd_ = dup(fd);
+    DIR *d = fdopendir(fd_);
+    if (!d)
+        RAISE(errno);
+ 
+    errno = 0;
+    while ((ent = readdir(d))) {
+        if (ent == NULL && errno != 0)
+            RAISE(errno);
+        if (!strcmp(ent->d_name, ".") || !(strcmp(ent->d_name, "..")))
+            continue;
+        ret = 1;
+        break;
+    }
+ 
+    ENFORCE(closedir(d));
+    return ret;
+}
+ 
+
+inline static int rmFiles(const char *pathname, const struct stat *sbuf, int type, struct FTW *ftwb) {
+    return remove(pathname);
+}
+
+inline static int rmtree(const char *path) {
+    // Delete the directory and its contents by traversing the tree in reverse order, without crossing mount boundaries and symbolic links
+    return nftw(path, rmFiles, OPEN_MAX, FTW_DEPTH|FTW_MOUNT|FTW_PHYS);
+}
+
+
+static unsigned int read_int(const char *fn, int octal) {
+    char line[256];
+    
+    FILE* f = fopen(fn, "r");
+    if (f == NULL)
+        RAISE(errno); 
+    if(fgets(line, sizeof(line), f) == NULL) {
+        printf("ERROR: file ‘%s’ does not contain required data...\n", fn);
+        abort();
+    }
+    line[strcspn(line, "\r\n")] = '\0';
+    ENFORCE(fclose(f));
+    unsigned int x;
+    if (octal) {
+        if (sscanf(line, "%o", &x) == EOF)
+            RAISE(errno);
+    } else {
+        if (sscanf(line, "%u", &x) == EOF)
+            RAISE(errno);
+    }
+    return x;
+}
+
+
+
+
+static int managed_unlink(const char *fpath, const struct stat *sb, int typeflag, struct FTW *ftwbuf) {
+    char fn[PATH_MAX] = "";
+    int x;
+    debug_print("fpath: `%s`...\n", fpath);
+
+    // make sure the subsequent call to substr can not have a buffer overflow
+    if (strlen(fpath) + 1 > PATH_MAX)
+        RAISE(ENAMETOOLONG);
+    x = substr(fpath, strlen(target_old) + strlen("/sources"), fn);
+
+    debug_print("filename: `%s`...\n", fn);
+
+    if (x == 0 && strlen(fn) > 0) {
+        char target_new_fn[PATH_MAX] = "";
+        create_filename(target_new_fn, target_new, "/sources", fn);
+
+        struct stat sb_target_new_fn;
+        // check if new_target also contains a file for the current path
+        x = lstat(target_new_fn, &sb_target_new_fn);
+        if (x != 0 && errno == ENOENT) {
+            char home_fn[PATH_MAX] = "";
+            create_filename(home_fn, home, "", fn);
+            debug_print("home filename: `%s`...\n", home_fn);
+
+            struct stat sb_home_fn;
+            if (lstat(home_fn, &sb_home_fn)==0) {
+                int fd_home_fn;
+                switch (sb_home_fn.st_mode & S_IFMT) {
+                    // symbolic link
+                    case S_IFLNK:
+                        fd_home_fn = ENFORCE(open(home_fn, O_RDONLY | O_PATH | O_NOFOLLOW));
+                        if (fd_md5_exists(fd_home_fn, home_fn)) {
+                            if (symlink_md5_verify(fd_home_fn, home_fn, fn, H_VOLATILE)) {
+                                printf("removing obsolete symlink ‘%s’...\n", home_fn);
+                                ENFORCE(unlinkat(fd_home_fn, "", 0));
+                            } else {
+                                printf("WARNING: obsolete symlink ‘%s’ has unmanaged target...\n", home_fn);
+                            }
+                        } else {
+                            printf("WARNING: file ‘%s’ should be managed and it would now be obsolete...\n", home_fn);
+                        }
+                        ENFORCE(close(fd_home_fn));
+                        break;
+                    // regular file
+                    case S_IFREG:
+                        fd_home_fn = ENFORCE(open(home_fn, O_RDONLY));
+                        if (fd_md5_exists(fd_home_fn, NULL)) {
+                            if (file_md5_verify(fd_home_fn, fn, H_VOLATILE)) {
+                                printf("removing obsolete and unchanged file ‘%s’...\n", home_fn);
+                                ENFORCE(unlinkat(fd_home_fn, "", 0));
+                            } else {
+                                printf("WARNING: obsolete file ‘%s’ has unmanaged content...\n", home_fn);
+                            }
+                        } else {
+                            printf("WARNING: file ‘%s’ should be managed and it would now be obsolete...\n", home_fn);
+                        }
+                        ENFORCE(close(fd_home_fn));
+                        break;
+                    // directory
+                    case S_IFDIR:
+                        fd_home_fn = ENFORCE(open(home_fn, O_RDONLY | O_DIRECTORY));
+                        if (fd_md5_exists(fd_home_fn, NULL)) {
+                            if (dir_empty(fd_home_fn) == 1) {
+                                printf("removing obsolete and empty directory ‘%s’...\n", home_fn);
+                                ENFORCE(unlinkat(fd_home_fn, "", 0));
+                            } else if (file_md5_verify(fd_home_fn, fn, H_VOLATILE)) {
+                                printf("removing obsolete and empty directory ‘%s’...\n", home_fn);
+                                ENFORCE(rmtree("$home/$fn"));
+                            } else {
+                                printf("WARNING: obsolete directory ‘%s’ contains unmanaged files...\n", home_fn);
+                            }
+                        } else {
+                            printf("WARNING: file ‘%s’ should be managed and it would now be obsolete...\n", home_fn);
+                        }
+                        ENFORCE(close(fd_home_fn));
+                        break;
+                    default:
+                        printf("WARNING: file ‘%s’ is of unmanageable type...\n", home_fn);
+                }
+            } else {
+                if (errno == ENOENT)
+                    printf("WARNING: obsolete file ‘%s’ does not exist anymore...\n", home_fn);
+                else
+                    RAISE(errno);
+            }
+        } else if (x != 0) {
+            RAISE(errno);
+        }
+        return 0;
+    } else {
+        return 0;
+    }
+}
+
+
+
+
+static inline int exists(const char* path, struct stat* sb) {
+    debug_print("check if path `%s` exists...", path);
+    int x = lstat(path, sb);
+    if (x == 0) {
+        return 1;
+    } else if (x != 0 && errno == ENOENT) {
+        return 0;
+    } else {
+        RAISE(errno);
+    }
+}
+
+
+static void atomic_switch(const char* fn, const char* home_fn_tmp, const char* home_fn) {
+    int allow_volatile;
+
+    char target_new_volatile[PATH_MAX] = "";
+    create_filename(target_new_volatile, target_new, "/volatiles", fn);
+    debug_print("target new volatile: `%s`...\n", target_new_volatile);
+            
+    struct stat sb_target_new_volatile;
+    // check if new_target also contains a file for the current path
+    if (exists(target_new_volatile, &sb_target_new_volatile)) {
+        debug_print("target new `%s` is VOLATILE...\n", home_fn);
+        allow_volatile = H_VOLATILE;
+    } else {
+        debug_print("target new `%s` is STATIC...\n", home_fn);
+        allow_volatile = H_STATIC;
+    }
+
+
+    struct stat sb_home_fn_tmp;
+    if (ENFORCE(lstat(home_fn_tmp, &sb_home_fn_tmp))==0) {
+        int fd_home_fn_tmp;
+        switch (sb_home_fn_tmp.st_mode & S_IFMT) {
+            // symbolic link
+            case S_IFLNK:
+                debug_print("switch symbolic link `%s`...\n", home_fn_tmp);
+                fd_home_fn_tmp = ENFORCE(open(home_fn_tmp, O_RDONLY | O_PATH | O_NOFOLLOW));
+                symlink_md5_update(fd_home_fn_tmp, home_fn_tmp, fn, allow_volatile);
+                ENFORCE(close(fd_home_fn_tmp));
+                break;
+            // regular file
+            case S_IFREG:
+                debug_print("switch regular file `%s`...\n", home_fn_tmp);
+                fd_home_fn_tmp = ENFORCE(open(home_fn_tmp, O_RDONLY));
+                file_md5_verify(fd_home_fn_tmp, fn, allow_volatile);
+                ENFORCE(close(fd_home_fn_tmp));
+                break;
+            // directory
+            case S_IFDIR:
+                debug_print("switch directory `%s`...\n", home_fn_tmp);
+                fd_home_fn_tmp = ENFORCE(open(home_fn_tmp, O_RDONLY | O_DIRECTORY));
+                file_md5_update(fd_home_fn_tmp, fn, allow_volatile);
+                ENFORCE(close(fd_home_fn_tmp));
+                break;
+            default:
+                printf("ERROR: file ‘%s’ is of unmanageable type...\n", home_fn_tmp);
+                exit(-1);
+        }
+    } else {
+        printf("ERROR: INTERNAL ERROR: ‘%s’ does not exist...\n", home_fn_tmp);
+        abort();
+    }
+
+
+    char buffer[PATH_MAX] = "";
+    create_filename(buffer, target_new, "/modes", fn);
+
+    struct stat sb_target_new_mode;
+    if (exists(buffer, &sb_target_new_mode)) {
+        create_filename(buffer, target_new, "/uids", fn);
+        unsigned int uid = read_int(buffer, 0);
+        
+        create_filename(buffer, target_new, "/gids", fn);
+        unsigned int gid = read_int(buffer, 0);
+        
+        create_filename(buffer, target_new, "/modes", fn);
+        unsigned int mode = read_int(buffer, 1);
+
+
+        ENFORCE(lstat(home_fn_tmp, &sb_home_fn_tmp));
+        ENFORCE(lchown(home_fn_tmp, uid, gid));
+
+        if ((sb_home_fn_tmp.st_mode & S_IFMT) != S_IFLNK);
+            ENFORCE(chmod(home_fn_tmp, mode));
+    }
+
+    ENFORCE(rename(home_fn_tmp, home_fn)); //TODO:: switch to renameat
+}
+
+
+
+static int managed_link(const char *fpath, const struct stat *sb, int typeflag, struct FTW *ftwbuf) {
+    debug_print("fpath: `%s`...\n", fpath);
+
+    char fn[PATH_MAX] = "";
+    int x;
+
+    // make sure the subsequent call to substr can not have a buffer overflow
+    if (strlen(fpath) + 1 > PATH_MAX)
+        RAISE(ENAMETOOLONG);
+    x = substr(fpath, strlen(target_new) + strlen("/sources"), fn);
+
+    debug_print("filename: `%s`...\n", fn);
+
+    if (x == 0 && strlen(fn) > 0) {
+        char home_fn[PATH_MAX] = "";
+        create_filename(home_fn, home, "", fn);
+        debug_print("home filename: `%s`...\n", home_fn);
+
+        char home_fn_tmp[PATH_MAX] = "";
+        create_filename(home_fn_tmp, home, fn, ".nixup-temporary-managed-resource");
+        debug_print("home filename tmp: `%s`...\n", home_fn_tmp);
+
+        struct stat sb_home_fn;
+        if (typeflag == FTW_D && typeflag == FTW_DP) {
+            debug_print("linking: target `%s` is a directory...\n", fpath);
+            if (!exists(home_fn, &sb_home_fn)) {
+                unlink(home_fn_tmp);
+
+                ENFORCE(mkdir(home_fn_tmp, S_IRWXU | S_IRGRP | S_IXGRP | S_IROTH | S_IXOTH)); //TODO: hope for O_TMPDIR option in mkdir/open
+
+                int fd_home_fn = ENFORCE(open(home_fn, O_RDONLY | O_DIRECTORY));
+                file_md5_update(fd_home_fn, fn, H_VOLATILE);
+                ENFORCE(close(fd_home_fn));
+
+                ENFORCE(rename(home_fn_tmp, home_fn)); //TODO:: switch to renameat
+            } else {
+                return 0;
+            }
+        } else if (typeflag == FTW_F || typeflag == FTW_SL) {
+            debug_print("linking: target `%s` is a file or a symbolic link...\n", fpath);
+            // make sure no un-managed data is lost
+            // check that a managed content did not change and so can safely be overridden
+            if (exists(home_fn, &sb_home_fn)) {
+                debug_print("linking: file `%s` exists in home with mode '%lo'...\n", home_fn, (unsigned long) sb_home_fn.st_mode);
+                int fd_home_fn;
+                switch (sb_home_fn.st_mode & S_IFMT) {
+                    // symbolic link
+                    case S_IFLNK:
+                        debug_print("linking: existing file `%s` is a symbolic link...\n", home_fn);
+                        fd_home_fn = ENFORCE(open(home_fn, O_RDONLY | O_PATH | O_NOFOLLOW));
+                        if (fd_md5_exists(fd_home_fn, home_fn)) {
+                            if (1!=symlink_md5_verify(fd_home_fn, home_fn, fn, H_VOLATILE)) {
+                                printf("ERROR: managed symbolic link ‘%s’ contains an unmanaged reference...\n", home_fn);
+                                exit(-1);
+                            }
+                        } else {
+                            printf("ERROR: file ‘%s’ already exists and so path cannot be managed...\n", home_fn);
+                            exit(-1);
+                        }
+                        ENFORCE(close(fd_home_fn));
+                        break;
+                    // regular file
+                    case S_IFREG:
+                        debug_print("linking: existing file `%s` is a regular file...\n", home_fn);
+                        fd_home_fn = ENFORCE(open(home_fn, O_RDONLY));
+                        if (fd_md5_exists(fd_home_fn, NULL)) {
+                            if (1!=file_md5_verify(fd_home_fn, fn, H_VOLATILE)) {
+                                printf("ERROR: managed file ‘%s’ contains unmanaged data...\n", home_fn);
+                                exit(-1);
+                            }
+                        } else {
+                            printf("ERROR: file ‘%s’ already exists and so path cannot be managed...\n", home_fn);
+                            exit(-1);
+                        }
+                        ENFORCE(close(fd_home_fn));
+                        break;
+                    // directory
+                    case S_IFDIR:
+                        debug_print("linking: existing file `%s` is a directory...\n", home_fn);
+                        fd_home_fn = ENFORCE(open(home_fn, O_RDONLY | O_DIRECTORY));
+                        if (fd_md5_exists(fd_home_fn, NULL)) {
+                            if (file_md5_verify(fd_home_fn, fn, H_VOLATILE)) {
+                                printf("ERROR: managed directory ‘%s’ contains unmanaged data...\n", home_fn);
+                                exit(-1);
+                            }
+                        } else {
+                            printf("ERROR: directory ‘%s’ already exists and so path cannot be managed...\n", home_fn);
+                            exit(-1);
+                        }
+                        ENFORCE(close(fd_home_fn));
+                        break;
+                    default:
+                        debug_print("linking: existing file `%s` is of type `%lo`...\n", home_fn, (unsigned long) (sb_home_fn.st_mode & S_IFMT));
+                        printf("ERROR: file ‘%s’ already exists and so path cannot be managed...\n", home_fn);
+                        exit(-1);
+                }
+            }
+
+            char target_new_dynamic[PATH_MAX] = "";
+            create_filename(target_new_dynamic, target_new, "/dynamics", fn);
+            debug_print("target new dynamic: `%s`...\n", target_new_dynamic);
+            
+            struct stat sb_target_new_dynamic;
+            if (exists(target_new_dynamic, &sb_target_new_dynamic)) {
+                debug_print("new target `%s` is dynamic...\n", target_new_dynamic);
+                int pid = ENFORCE(fork());
+                int status;
+                if (pid == 0) {
+                    // TODO: check whether ftw uses O_CLOXEC and if not switch ftw to fts
+                    //       so that all file descriptors can be closed properly before execve
+                    ENFORCE(prctl(PR_SET_PDEATHSIG, SIGTERM));
+                    ENFORCE(setgroups(1, &rgid));
+                    ENFORCE(setregid(rgid, rgid));
+                    ENFORCE(setreuid(rgid, ruid));
+            
+                    char *cargv[] = { NULL, home_fn, home_fn_tmp, NULL };
+                    char *cenvp[] = { NULL };
+                    ENFORCE(execve(fpath, cargv, cenvp));
+                } else {
+                    ENFORCE(waitpid(pid, &status, 0));
+                    if (WIFEXITED(status) != 0 || WEXITSTATUS(status) != 0) {
+                        printf("ERROR: dynamically executed subroutine `%s` did not succeed...\n", fpath);
+                        abort();
+                    }
+                }
+            
+                atomic_switch(fn, home_fn_tmp, home_fn);
+            } else {
+                char target_new_fn[PATH_MAX] = "";
+                create_filename(target_new_fn, target_new, "/sources", fn);
+
+                debug_print("new target `%s` is not dynamic...\n", target_new_fn);
+
+                if ((sb_home_fn.st_mode & S_IFMT) == S_IFDIR)
+                    ENFORCE(rmtree(home_fn));
+    
+
+                char target_new_mode[PATH_MAX] = "";
+                create_filename(target_new_mode, target_new, "/modes", fn);
+
+                struct stat sb_target_new_mode;
+                if (exists(target_new_mode, &sb_target_new_mode)) {
+                    unlink(home_fn_tmp); // TODO: proper error handling
+
+                    FILE *from = fopen(target_new_fn, "r");
+                    FILE *to = fopen(home_fn_tmp, "w");
+                    char buffer[BUFSIZ];
+                    size_t n;
+
+                    debug_print("copy new target `%s` to  `%s`...\n", target_new_fn, home_fn_tmp);
+                    while ((n = fread(buffer, sizeof(char), sizeof(buffer), from)) > 0)
+                    {
+                        if (ENFORCE(fwrite(buffer, sizeof(char), n, to)) != n) {
+                            printf("ERROR: failed to copy from `%s` to `%s`...", target_new_fn, home_fn_tmp);
+                            abort();
+                        }
+                    }
+                    if (ferror(from))
+                        RAISE(ferror(from));
+
+                    atomic_switch(fn, home_fn_tmp, home_fn);
+                } else {
+                    char link[PATH_MAX];
+                    if (realpath(target_new_fn, link) == NULL)
+                        RAISE(errno);
+
+                    
+                    debug_print("create link: `%s`...\n", link);
+                    
+                    if ((sb_home_fn.st_mode & S_IFMT) == S_IFLNK) {
+                        debug_print("symbolic link `%s` already exists in home...\n", home_fn);
+                        char buf[PATH_MAX];
+                        ssize_t nbytes;
+                        
+                        buf[PATH_MAX-1] = '\0';
+                        nbytes = ENFORCE(readlink(home_fn, buf, PATH_MAX));
+                        if (nbytes == PATH_MAX && buf[PATH_MAX-1] != '\0') {
+                            RAISE(ENAMETOOLONG);
+                        }
+                        buf[nbytes] = '\0';
+
+                        if (strcmp(buf, link) != 0) {
+                            unlink(home_fn_tmp);
+                            ENFORCE(symlink(link,home_fn_tmp));
+                            atomic_switch(fn, home_fn_tmp, home_fn);
+                        } else
+                            debug_print("old symbolic link `%s` is identical to new one...\n", home_fn);
+
+                    } else {
+                        debug_print("symbolic link `%s` is new in home...\n", home_fn);
+                        unlink(home_fn_tmp);
+                        ENFORCE(symlink(link,home_fn_tmp));
+                        atomic_switch(fn, home_fn_tmp, home_fn);
+                    }
+                }
+            }
+        } else {
+            printf("ERROR: INTERNAL ERROR: only directories and files are allowed at `%s`...", fpath);
+            abort();
+        }
+    }
+    return 0;
+}
+
+
+
+
+
+int main(int argc, char* argv[])
+{
+    ruid = getuid();
+    rgid = getgid();
+    euid = geteuid();
+    egid = getegid();
+    ENFORCE(setegid(rgid));
+    ENFORCE(seteuid(ruid));
+
+
+    if (argc > 1) {
+        char* command = argv[1];
+        if (strcmp(command, "switch")==0 && argc==5) {
+            strlcpy(home, argv[2], PATH_MAX);
+            strlcpy(target_old, argv[3], PATH_MAX);
+            strlcpy(target_new, argv[4], PATH_MAX);
+
+            debug_print("home: `%s`...\n", home);
+            debug_print("target_old: `%s`...\n", target_old);
+            debug_print("target_new: `%s`...\n", target_new);
+            
+            char target_old_sources[PATH_MAX] = "";
+            create_filename(target_old_sources, target_old, "/sources", "");
+            nftw(target_old_sources, managed_unlink, OPEN_MAX, FTW_DEPTH|FTW_MOUNT|FTW_PHYS);
+
+            char target_new_sources[PATH_MAX] = "";
+            create_filename(target_new_sources, target_new, "/sources", "");
+            nftw(target_new_sources, managed_link, OPEN_MAX, FTW_MOUNT|FTW_PHYS);
+        } else if (strcmp(command, "link")==0 && argc==4) {
+            strlcpy(home, argv[2], PATH_MAX);
+            strlcpy(target_old, "", PATH_MAX);
+            strlcpy(target_new, argv[3], PATH_MAX);
+
+            char target_new_sources[PATH_MAX] = "";
+            create_filename(target_new_sources, target_new, "/sources", "");
+            nftw(target_new_sources, managed_link, OPEN_MAX, FTW_MOUNT|FTW_PHYS);
+        } else if (strcmp(command, "unlink")==0 && argc==4) {
+            strlcpy(home, argv[2], PATH_MAX);
+            strlcpy(target_old, argv[3], PATH_MAX);
+            strlcpy(target_new, "", PATH_MAX);
+
+            char target_old_sources[PATH_MAX] = "";
+            create_filename(target_old_sources, target_old, "/sources", "");
+            nftw(target_old_sources, managed_unlink, OPEN_MAX, FTW_DEPTH|FTW_MOUNT|FTW_PHYS);
+        } else if (strcmp(command, "cleanup")==0 && argc==3) {
+            strlcpy(home, argv[2], PATH_MAX);
+            strlcpy(target_old, "", PATH_MAX);
+            strlcpy(target_new, "", PATH_MAX);
+            //TODO
+        } else {
+            printf("Incorrect usage! Valid commands are 'switch', 'link', 'unlink' or 'cleanup' with the corresponding parameters\n");
+            exit(-1);
+        }
+    } else {
+        printf("Incorrect usage! Valid commands are 'switch', 'link', 'unlink' or 'cleanup' with the corresponding parameters\n");
+        exit(-1);
+    }
+
+    exit(0);
+}
diff --git a/nixos/modules/installer/tools/nixos-prepare-root.sh b/nixos/modules/installer/tools/nixos-prepare-root.sh
index ed5af234fec9..073b872fa492 100644
--- a/nixos/modules/installer/tools/nixos-prepare-root.sh
+++ b/nixos/modules/installer/tools/nixos-prepare-root.sh
@@ -90,6 +90,7 @@ ln -sfn /nix/var/nix/profiles/system $mountPoint/run/current-system
 
 # Copy the NixOS/Nixpkgs sources to the target as the initial contents of the NixOS channel.
 install -m 0755 -d $mountPoint/nix/var/nix/profiles
+install -m 1777 -d $mountPoint/nix/var/nix/profiles/nixup
 install -m 1777 -d $mountPoint/nix/var/nix/profiles/per-user
 install -m 0755 -d $mountPoint/nix/var/nix/profiles/per-user/root
 
diff --git a/nixos/modules/installer/tools/tools.nix b/nixos/modules/installer/tools/tools.nix
index 9b5273b9be0c..feb38212d7ae 100644
--- a/nixos/modules/installer/tools/tools.nix
+++ b/nixos/modules/installer/tools/tools.nix
@@ -70,6 +70,17 @@ let
     inherit (config.system) nixosVersion nixosCodeName nixosRevision;
   };
 
+  nixup-rebuild =
+    let fallback = import ./nix-fallback-paths.nix; in
+    makeProg {
+      name = "nixup-rebuild";
+      src = ./nix__-rebuild.sh;
+      flavour = "nixup";
+      nix = config.nix.package.out;
+      nix_x86_64_linux = fallback.x86_64-linux;
+      nix_i686_linux = fallback.i686-linux;
+    };
+
 in
 
 {
@@ -87,7 +98,7 @@ in
       ];
 
     system.build = {
-      inherit nixos-install nixos-prepare-root nixos-generate-config nixos-option nixos-rebuild;
+      inherit nixos-install nixos-prepare-root nixos-generate-config nixos-option nixos-rebuild nixup-rebuild;
     };
 
   };
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 11f3245e58c1..1318ad7b534b 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -12,6 +12,7 @@
   ./config/krb5/default.nix
   ./config/ldap.nix
   ./config/networking.nix
+  ./config/nixup.nix
   ./config/no-x-libs.nix
   ./config/nsswitch.nix
   ./config/power-management.nix
diff --git a/nixos/modules/programs/environment.nix b/nixos/modules/programs/environment.nix
index a1708c4db9e5..20781e0c8e1a 100644
--- a/nixos/modules/programs/environment.nix
+++ b/nixos/modules/programs/environment.nix
@@ -15,6 +15,8 @@ with lib;
         PAGER = mkDefault "less -R";
         EDITOR = mkDefault "nano";
         XCURSOR_PATH = [ "$HOME/.icons" ];
+      } // optionalAttrs config.nixup.enable {
+        NIXUP_API = "${config.system.build.nixup-rebuild}";
       };
 
     environment.profiles =
@@ -52,6 +54,10 @@ with lib;
 
          export NIX_USER_PROFILE_DIR="/nix/var/nix/profiles/per-user/$USER"
          export NIX_PROFILES="${concatStringsSep " " (reverseList config.environment.profiles)}"
+         ${optionalString config.nixup.enable ''
+           export NIXUP_CONFIG="''${XDG_CONFIG_HOME:-$HOME/.config}/nixup/profile.nix"
+           export NIXUP_RUNTIME_DIR="''${XDG_RUNTIME_DIR:-/run/user/$(id -u $USER)}/nixup"
+         ''}
       '';
 
   };
diff --git a/nixos/modules/programs/shell.nix b/nixos/modules/programs/shell.nix
index 4a4a492bb3fc..41eeeb8fcef4 100644
--- a/nixos/modules/programs/shell.nix
+++ b/nixos/modules/programs/shell.nix
@@ -23,6 +23,7 @@ with lib;
         fi
 
         if test -w $HOME; then
+          ${if ! config.nixup.enable then ''
           if ! test -L $HOME/.nix-profile; then
               if test "$USER" != root; then
                   ln -s $NIX_USER_PROFILE_DIR/profile $HOME/.nix-profile
@@ -31,6 +32,33 @@ with lib;
                   ln -s /nix/var/nix/profiles/default $HOME/.nix-profile
               fi
           fi
+          '' else
+             let
+               defaultProfile = pkgs.writeText "nixup-default-profile"
+                 ''
+                   # NixUP configuration root file
+
+                   {config, lib, pkgs, ...}:
+
+                   with lib;
+
+                   {
+                     config = {
+
+                     };
+
+                   }
+                 '';
+             in ''
+          # Create default nixup configuration directory
+
+          if ! test -e ''${XDG_CONFIG_HOME:-$HOME/.config}/nixup; then
+              mkdir -m 0755 -p ''${XDG_CONFIG_HOME:-$HOME/.config}/nixup
+          fi
+          if [ -d ''${XDG_CONFIG_HOME:-$HOME/.config}/nixup -a ! -e ''${XDG_CONFIG_HOME:-$HOME/.config}/nixup/profile.nix ]; then
+              cat ${defaultProfile} > ''${XDG_CONFIG_HOME:-$HOME/.config}/nixup/profile.nix
+          fi
+          ''}
 
           # Subscribe the root user to the NixOS channel by default.
           if [ "$USER" = root -a ! -e $HOME/.nix-channels ]; then
diff --git a/nixos/modules/services/misc/nix-daemon.nix b/nixos/modules/services/misc/nix-daemon.nix
index beca820d2d60..15cd44b4b232 100644
--- a/nixos/modules/services/misc/nix-daemon.nix
+++ b/nixos/modules/services/misc/nix-daemon.nix
@@ -448,6 +448,8 @@ in
           /nix/var/log/nix/drvs \
           /nix/var/nix/channel-cache
         mkdir -m 1777 -p \
+          /nix/var/nix/gcroots/nixup \
+          /nix/var/nix/profiles/nixup \
           /nix/var/nix/gcroots/per-user \
           /nix/var/nix/profiles/per-user \
           /nix/var/nix/gcroots/tmp
