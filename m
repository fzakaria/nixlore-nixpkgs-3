From: "Ben Gamari" <ben@smart-cactus.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 034/100] gcc 6: Allow cross-compilation
Date: Sat, 28 Oct 2017 00:06:49 +0000
Message-ID: <30882.patch.973a801def89@nixpkgs.nixlore.dev>
In-Reply-To: <30882@nixpkgs.nixlore.dev>
References: <30882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30882/commits/973a801def89434c50c14e7e9932ed8c4c7cc70e
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/gcc/6/default.nix | 39 +++++++++++++++++++-
 1 file changed, 38 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/gcc/6/default.nix b/pkgs/development/compilers/gcc/6/default.nix
index df0c1578daed..0f31cf907509 100644
--- a/pkgs/development/compilers/gcc/6/default.nix
+++ b/pkgs/development/compilers/gcc/6/default.nix
@@ -326,7 +326,44 @@ stdenv.mkDerivation ({
   + stdenv.lib.optionalString (langJava || langGo) ''
     export lib=$out;
   ''
-  ;
+  + stdenv.lib.optionalString (buildPlatform != hostPlatform)
+  (let yesFuncs = [
+        "asprintf" "atexit"
+        "basename" "bcmp" "bcopy" "bsearch" "bzero"
+        "calloc" "canonicalize_file_name" "clock"
+        "dup3"
+        "ffs" "fork" "__fsetlocking"
+        "getcwd" "getpagesize" "getrlimit" "getrusage" "gettimeofday"
+        "index" "insque"
+        "memchr" "memcmp" "mempcpy" "memcpy" "memmem" "memmove" "memset" "mkstemps"
+        "on_exit"
+        "psignal" "putenv"
+        "random" "realpath" "rename" "rindex"
+        "sbrk" "setenv" "setrlimit" "sigsetmask" "snprintf"
+        "stpcpy" "stpncpy" "strcasecmp" "strchr" "strdup"
+        "strerror" "strncasecmp" "strndup" "strnlen" "strrchr" "strsignal" "strstr"
+        "strtod" "strtol" "strtoul" "strtoll" "strtoull" "strverscmp"
+        "sysconf" "sysctl"
+        "times" "tmpnam"
+        "vfork" "vasprintf" "vfprintf" "vprintf" "vsprintf" "vsnprintf"
+        "wait3" "wait4" "waitpid"
+      ];
+      noFuncs = [
+        "_doprnt"
+        "getsysinfo"
+        "pstat_getdynamic" "pstat_getstatic"
+        "setproctitle" "spawnvpe" "spawnve" "sysmp"
+        "table"
+      ];
+   in stdenv.lib.concatStringsSep "\n"
+        ([ ''
+           export ac_cv_search_strerror=""
+           export libiberty_cv_var_sys_errlist=yes
+           export libiberty_cv_var_sys_nerr=yes
+           export libiberty_cv_var_sys_siglist=yes
+         ''] ++ map (func: "export ac_cv_func_${func}=yes") yesFuncs
+         ++ map (func: "export ac_cv_func_${func}=no") noFuncs)
+  );
 
   dontDisableStatic = true;
 
