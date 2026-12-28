From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/taskserver: prevent taskd user from escalating to root
Date: Mon, 28 Dec 2026 14:04:47 +0000
Message-ID: <608502.patch.318b41de7c93@nixpkgs.nixlore.dev>
In-Reply-To: <608502@nixpkgs.nixlore.dev>
References: <608502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608502/commits/318b41de7c93d2899d95ac7cc2f3a03ae3252488
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes GHSA-cxxf-2hv6-rv66.

* dataDir is now root-owned with the sticky bit, so taskd can still
  write there but can no longer rename or replace the root-owned `keys`.
* `keys` stays under dataDir instead of moving elsewhere, to keep the
  fix small enough to backport. taskserver-ca migrates the old
  taskd-owned layout and refuses to start if it finds anything taskd
  could have planted.
* nixos-taskserver checks the whole `keys` tree before acting as root,
  since taskserver-ca is only a soft dependency and the CLI can also be
  run by hand.
* Files under `orgs`, which taskd controls, are read and removed as
  taskd, not as root.
* Organisation and user names containing `/` are refused, both by the
  helper and at evaluation. Most of the clients do not properly work
  with it anyway.
---
 .../manual/release-notes/rl-2705.section.md   |   7 ++
 .../services/misc/taskserver/default.nix      |  62 ++++++++++-
 .../services/misc/taskserver/helper-tool.py   | 104 ++++++++++++++----
 3 files changed, 145 insertions(+), 28 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index d3dd154075d7..5cc895c79330 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -80,6 +80,13 @@
   Anthropic Vertex (Claude through Google Cloud) is no longer available during setup.
   See the [upstream release notes](https://github.com/open-gsd/gsd-pi/releases/tag/v1.24.3) for other changes.
 
+- `services.taskserver` no longer lets [](#opt-services.taskserver.user) take over root-owned files ([GHSA-cxxf-2hv6-rv66](https://github.com/NixOS/nixpkgs/security/advisories/GHSA-cxxf-2hv6-rv66)). Previously, that user, and members of [](#opt-services.taskserver.group), could replace `keys` in [](#opt-services.taskserver.dataDir) with a symlink, or create users with crafted names, to get root to change the owner of or delete any directory when the service restarted. Existing installations are migrated automatically, by `systemd-tmpfiles` and, with automatic PKI, the next time the service starts:
+  - [](#opt-services.taskserver.dataDir) is now owned by `root` with mode `1770`. The taskserver user can still manage its own files there.
+  - With automatic PKI, `keys` and all directories below it are now owned by `root`. They stay readable for [](#opt-services.taskserver.group), but tools that write into `keys` as the taskserver user no longer work.
+  - With automatic PKI, `taskserver.service` and `nixos-taskserver` refuse to run if anything in `keys` is not a directory or a single-link regular file, owned by and only writable by `root`. Such entries suggest that the taskserver user was compromised, and new certificates and keys should then be generated.
+  - With manual PKI (any `services.taskserver.pki.manual.*` option set), `nixos-taskserver` no longer tries to revoke certificates when deleting users and organisations, so you need to revoke them yourself.
+  - User and organisation names containing `/` are now refused. Taskwarrior clients cannot sync with such users anyway, as `taskd.credentials` is split on `/`. Existing ones are ignored by `nixos-taskserver` and have to be removed manually from `orgs` in [](#opt-services.taskserver.dataDir), and declaring one in [](#opt-services.taskserver.organisations) is now an evaluation error.
+
 - `services.prosody.muc.*.roomDefaultPublic` now defaults to `false` instead of `true` to match the upstream Prosody default (`muc_room_default_public`).
   Newly created MUC rooms will no longer be publicly listed by default unless explicitly configured.
   Set `roomDefaultPublic = true;` on your MUC component(s) to restore the previous behavior.
diff --git a/nixos/modules/services/misc/taskserver/default.nix b/nixos/modules/services/misc/taskserver/default.nix
index 8a860ba44142..abd8a3f10e55 100644
--- a/nixos/modules/services/misc/taskserver/default.nix
+++ b/nixos/modules/services/misc/taskserver/default.nix
@@ -145,6 +145,7 @@ let
         cat "${
           pkgs.replaceVars ./helper-tool.py {
             inherit taskd certtool;
+            inherit (pkgs) coreutils;
             inherit (cfg)
               dataDir
               user
@@ -440,6 +441,31 @@ in
 
   config = lib.mkMerge [
     (lib.mkIf cfg.enable {
+      assertions =
+        let
+          names = lib.concatLists (
+            lib.mapAttrsToList (org: orgCfg: [ org ] ++ orgCfg.users) cfg.organisations
+          );
+          invalidNames = lib.filter (
+            name:
+            lib.elem name [
+              ""
+              "."
+              ".."
+            ]
+            || lib.hasInfix "/" name
+          ) names;
+        in
+        [
+          {
+            assertion = invalidNames == [ ];
+            message = ''
+              services.taskserver.organisations: organisation and user names must not
+              be empty, `.` or `..`, or contain `/`: ${lib.concatStringsSep ", " invalidNames}
+            '';
+          }
+        ];
+
       environment.systemPackages = [ nixos-taskserver ];
 
       users.users = lib.optionalAttrs (cfg.user == "taskd") {
@@ -498,8 +524,8 @@ in
       };
 
       systemd.tmpfiles.rules = [
-        "d ${cfg.dataDir} 0770 ${cfg.user} ${cfg.group}"
-        "z ${cfg.dataDir} 0770 ${cfg.user} ${cfg.group}"
+        "d ${cfg.dataDir} 1770 root ${cfg.group}"
+        "z ${cfg.dataDir} 1770 root ${cfg.group}"
       ];
 
       systemd.services.taskserver-init = {
@@ -577,8 +603,36 @@ in
             fi
           }
 
-          mkdir -m 0700 -p "${cfg.dataDir}/keys"
-          chown root:root "${cfg.dataDir}/keys"
+          keys="${cfg.dataDir}/keys"
+
+          # systemd-tmpfiles might not have run yet when upgrading.
+          chown root:"${cfg.group}" "${cfg.dataDir}"
+          chmod 1770 "${cfg.dataDir}"
+          mkdir -m 0700 -p "$keys"
+          # Older versions left $keys owned by ${cfg.user}. Once it is owned by
+          # root, the sticky bit on ${cfg.dataDir} prevents it from being
+          # replaced.
+          chown -h --from=${cfg.user} root "$keys"
+          if [ -L "$keys" ] || [ ! -d "$keys" ]; then
+            echo "$keys is not a directory, refusing to continue." >&2
+            exit 1
+          fi
+          check_keys() {
+            unexpected="$(find "$keys" "$@" -printf '%M %u %n %p\n')"
+            if [ -n "$unexpected" ]; then
+              echo "Unexpected entries found in $keys, refusing to continue:" >&2
+              echo "$unexpected" >&2
+              exit 1
+            fi
+          }
+          # Only directories were ever owned by ${cfg.user}.
+          check_keys ! -type d ! -user 0
+          chown -R -h --from=${cfg.user} root "$keys"
+          # Anything created by ${cfg.user} while chown was running is still
+          # owned by it, and anything it made writable before is still
+          # writable by its group.
+          check_keys \( ! \( -type d -o -type f \) -o ! -user 0 -o -perm /022 \
+            -o \( -type f -links +1 \) \)
 
           if [ ! -e "${cfg.dataDir}/keys/ca.key" ]; then
             silent_certtool -p \
diff --git a/nixos/modules/services/misc/taskserver/helper-tool.py b/nixos/modules/services/misc/taskserver/helper-tool.py
index b1eebb07686b..ab6ae81368d5 100644
--- a/nixos/modules/services/misc/taskserver/helper-tool.py
+++ b/nixos/modules/services/misc/taskserver/helper-tool.py
@@ -3,6 +3,7 @@ import json
 import pwd
 import os
 import re
+import stat
 import string
 import subprocess
 import sys
@@ -19,6 +20,7 @@ CERT_BITS = "@certBits@"
 CLIENT_EXPIRATION = "@clientExpiration@"
 CRL_EXPIRATION = "@crlExpiration@"
 
+COREUTILS = "@coreutils@"
 TASKD_COMMAND = "@taskd@"
 TASKD_DATA_DIR = "@dataDir@"
 TASKD_USER = "@user@"
@@ -57,10 +59,20 @@ class TaskdError(OSError):
 def run_as_taskd_user():
     uid = pwd.getpwnam(TASKD_USER).pw_uid
     gid = grp.getgrnam(TASKD_GROUP).gr_gid
+    if os.geteuid() == 0:
+        os.setgroups([])
     os.setgid(gid)
     os.setuid(uid)
 
 
+def coreutils_cmd(cmd, *args):
+    return subprocess.check_output(
+        [os.path.join(COREUTILS, "bin", cmd)] + list(args),
+        preexec_fn=run_as_taskd_user,
+        encoding="utf-8",
+    )
+
+
 def run_as_taskd_group():
     gid = grp.getgrnam(TASKD_GROUP).gr_gid
     os.setgid(gid)
@@ -109,13 +121,23 @@ def mkpath(*args):
     return os.path.join(TASKD_DATA_DIR, "orgs", *args)
 
 
+def valid_name(name):
+    return name not in ("", ".", "..") and "/" not in name
+
+
+def check_name(name):
+    if not valid_name(name):
+        raise TaskdError("Invalid name {!r}.".format(name))
+    return name
+
+
 def mark_imperative(*path):
     """
     Mark the specified path as being imperatively managed by creating an empty
     file called ".imperative", so that it doesn't interfere with the
     declarative configuration.
     """
-    open(os.path.join(mkpath(*path), ".imperative"), 'a').close()
+    coreutils_cmd("touch", os.path.join(mkpath(*path), ".imperative"))
 
 
 def is_imperative(*path):
@@ -132,7 +154,8 @@ def is_imperative(*path):
 
 
 def fetch_username(org, key):
-    for line in open(mkpath(org, "users", key, "config"), "r"):
+    config = coreutils_cmd("cat", mkpath(org, "users", key, "config"))
+    for line in config.splitlines():
         match = RE_CONFIGUSER.match(line)
         if match is None:
             continue
@@ -160,9 +183,9 @@ def generate_key(org, user):
         sys.stderr.write(msg.format(user))
         return
 
-    keysdir = os.path.join(TASKD_DATA_DIR, "keys" )
-    orgdir  = os.path.join(keysdir       , org    )
-    userdir = os.path.join(orgdir        , user   )
+    keysdir = os.path.join(TASKD_DATA_DIR, "keys")
+    orgdir = os.path.join(keysdir, check_name(org))
+    userdir = os.path.join(orgdir, check_name(user))
     if os.path.exists(userdir):
         raise OSError("Keyfile directory for {} already exists.".format(user))
 
@@ -170,20 +193,18 @@ def generate_key(org, user):
     pubcert = os.path.join(userdir, "public.cert")
 
     try:
-        # We change the permissions and the owner ship of the base directories
-        # so that cfg.group and cfg.user could read the directories' contents.
-        # See also: https://bugs.python.org/issue42367
+        # Allow cfg.group to read the contents of the key directories, but
+        # keep them owned by root: they must never be writable by cfg.user,
+        # otherwise it could plant symlinks that root would then follow.
+        gid = grp.getgrnam(TASKD_GROUP).gr_gid
         for bd in [keysdir, orgdir, userdir]:
-            # Allow cfg.group, but not others to read the contents of this group
-            os.makedirs(bd, exist_ok=True)
-            # not using mode= argument to makedirs intentionally - forcing the
-            # permissions we want
-            os.chmod(bd, mode=0o750)
-            os.chown(
-                bd,
-                uid=pwd.getpwnam(TASKD_USER).pw_uid,
-                gid=grp.getgrnam(TASKD_GROUP).gr_gid,
-            )
+            os.makedirs(bd, mode=0o750, exist_ok=True)
+            fd = os.open(bd, os.O_RDONLY | os.O_DIRECTORY | os.O_NOFOLLOW)
+            try:
+                os.fchown(fd, 0, gid)
+                os.fchmod(fd, 0o750)
+            finally:
+                os.close(fd)
 
         certtool_cmd("-p", "--bits", CERT_BITS, "--outfile", privkey)
         os.chmod(privkey, 0o640)
@@ -206,13 +227,21 @@ def generate_key(org, user):
                 "--template", template,
                 "--outfile", pubcert
             )
+        os.chmod(pubcert, 0o644)
     except:
-        rmtree(userdir)
+        rmtree(userdir, ignore_errors=True)
         raise
 
 
 def revoke_key(org, user):
-    basedir = os.path.join(TASKD_DATA_DIR, "keys", org, user)
+    if not IS_AUTO_CONFIG:
+        msg = "Automatic PKI handling is disabled, you need to " \
+              "manually revoke the client certificate for user {}.\n"
+        sys.stderr.write(msg.format(user))
+        return
+
+    basedir = os.path.join(TASKD_DATA_DIR, "keys", check_name(org),
+                           check_name(user))
     if not os.path.exists(basedir):
         raise OSError("Keyfile directory for {} doesn't exist.".format(user))
 
@@ -320,6 +349,7 @@ class Organisation(object):
         if self.ignore_imperative and is_imperative(self.name):
             return None
         if name not in self.users.keys():
+            check_name(name)
             output = taskd_cmd("add", "user", self.name, name,
                                capture_stdout=True, encoding='utf-8')
             key = RE_USERKEY.search(output)
@@ -344,7 +374,7 @@ class Organisation(object):
                 return
 
             # Work around https://bug.tasktools.org/browse/TD-40:
-            rmtree(mkpath(self.name, "users", user.key))
+            coreutils_cmd("rm", "-rf", mkpath(self.name, "users", user.key))
 
             revoke_key(self.name, name)
             del self._lazy_users[name]
@@ -383,8 +413,13 @@ class Organisation(object):
         result = {}
         for key in os.listdir(mkpath(self.name, "users")):
             user = fetch_username(self.name, key)
-            if user is not None:
-                result[user] = User(self.name, user, key)
+            if user is None:
+                continue
+            if not valid_name(user):
+                sys.stderr.write("Ignoring user {} with invalid name {!r}.\n"
+                                 .format(key, user))
+                continue
+            result[user] = User(self.name, user, key)
         return result
 
     def get_group(self, name):
@@ -417,6 +452,7 @@ class Manager(object):
         exists.
         """
         if name not in self.orgs.keys():
+            check_name(name)
             taskd_cmd("add", "org", name)
             neworg = Organisation(name, self.ignore_imperative)
             self._lazy_orgs[name] = neworg
@@ -468,8 +504,28 @@ def cli(ctx):
     """
     Manage Taskserver users and certificates
     """
+    os.umask(0o022)
     if not IS_AUTO_CONFIG:
         return
+    # Keys are handled as root using plain paths, which is only safe as long as
+    # the 'taskd' user can't tamper with the keys directory.
+    try:
+        st = os.stat(TASKD_DATA_DIR)
+    except FileNotFoundError:
+        ctx.fail("Missing data directory {}.".format(TASKD_DATA_DIR))
+    if not stat.S_ISDIR(st.st_mode) or st.st_uid != 0 or \
+       not st.st_mode & stat.S_ISVTX or st.st_mode & stat.S_IWOTH:
+        ctx.fail("{} must be a directory owned by root with the sticky bit"
+                 " set.".format(TASKD_DATA_DIR))
+    keysdir = os.path.join(TASKD_DATA_DIR, "keys")
+    for root, dirs, files in os.walk(keysdir):
+        for path in [root] + [os.path.join(root, n) for n in dirs + files]:
+            st = os.lstat(path)
+            if not (stat.S_ISDIR(st.st_mode) or stat.S_ISREG(st.st_mode)) or \
+               st.st_uid != 0 or \
+               st.st_mode & 0o022 or \
+               (stat.S_ISREG(st.st_mode) and st.st_nlink > 1):
+                ctx.fail("Unexpected entry {}, refusing to continue.".format(path))
     for path in (CA_KEY, CA_CERT, CRL_FILE):
         if not os.path.exists(path):
             msg = "CA setup not done or incomplete, missing file {}."
@@ -572,7 +628,7 @@ def add_org(name):
     """
     Create an organisation with the specified name.
     """
-    if os.path.exists(mkpath(name)):
+    if os.path.exists(mkpath(check_name(name))):
         msg = "Organisation with name {} already exists."
         sys.exit(msg.format(name))
 
