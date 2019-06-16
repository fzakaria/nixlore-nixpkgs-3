From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sublime3: fix gksu support
Date: Sun, 16 Jun 2019 19:46:46 +0000
Message-ID: <63236.patch.65b49e387113@nixpkgs.nixlore.dev>
In-Reply-To: <63236@nixpkgs.nixlore.dev>
References: <63236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63236/commits/65b49e387113e412547ecd2a018659d6d0a86ef1
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After bumping sublime3 in #61636 we realized that saving files as root
doesn't work anymore and somehow the paths weren't patched by
`libredirect`.

After some debugging it came out that sublime uses `posix_spawnp(3)` to
start new processes internally which resulted in a broken `execve(2)`
syscall that attempted to use `/usr/bin/gksudo`. Wrapping `posix_spawnp`
appears to fix the problem.

However it seems the use of `pkexec` isn't sufficient anymore and
`gksudo` is required which is why this part has been removed from the
package.

On a side note: it's been decided to remain using `libredirect` rather
than FHS user environments to ensure that it's still possible to edit
global files like `/etc/nixos/configuration.nix`.
---
 pkgs/applications/editors/sublime/3/common.nix |  8 ++------
 pkgs/build-support/libredirect/libredirect.c   | 13 +++++++++++++
 2 files changed, 15 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/editors/sublime/3/common.nix b/pkgs/applications/editors/sublime/3/common.nix
index 214e53262b5c..ff2baadf0107 100644
--- a/pkgs/applications/editors/sublime/3/common.nix
+++ b/pkgs/applications/editors/sublime/3/common.nix
@@ -1,13 +1,10 @@
 { buildVersion, x32sha256, x64sha256, dev ? false }:
 
 { fetchurl, stdenv, xorg, glib, glibcLocales, gtk2, gtk3, cairo, pango, libredirect, makeWrapper, wrapGAppsHook
-, pkexecPath ? "/run/wrappers/bin/pkexec", gksuSupport ? false, gksu
-, writeScript, common-updater-scripts, curl, gnugrep
+, gksu, writeScript, common-updater-scripts, curl, gnugrep
 , openssl, bzip2, bash, unzip, zip
 }:
 
-assert gksuSupport -> gksu != null;
-
 let
   pname = "sublimetext3";
   packageAttribute = "sublime3${stdenv.lib.optionalString dev "-dev"}";
@@ -31,8 +28,7 @@ let
       "x64";
 
   libPath = stdenv.lib.makeLibraryPath [ xorg.libX11 glib (if usesGtk2 then gtk2 else gtk3) cairo pango ];
-  redirects = [ "/usr/bin/pkexec=${pkexecPath}" ]
-    ++ stdenv.lib.optional gksuSupport "/usr/bin/gksudo=${gksu}/bin/gksudo";
+  redirects = [ "/usr/bin/gksudo=${gksu}/bin/gksudo" ];
 in let
   binaryPackage = stdenv.mkDerivation {
     pname = "${pname}-bin";
diff --git a/pkgs/build-support/libredirect/libredirect.c b/pkgs/build-support/libredirect/libredirect.c
index 655399af58f5..ee32697067f6 100644
--- a/pkgs/build-support/libredirect/libredirect.c
+++ b/pkgs/build-support/libredirect/libredirect.c
@@ -160,6 +160,19 @@ int posix_spawn(pid_t * pid, const char * path,
     return posix_spawn_real(pid, rewrite(path, buf), file_actions, attrp, argv, envp);
 }
 
+int posix_spawnp(pid_t * pid, const char * path,
+    const posix_spawn_file_actions_t * file_actions,
+    const posix_spawnattr_t * attrp,
+    char * const argv[], char * const envp[])
+{
+    int (*posix_spawnp_real) (pid_t *, const char *,
+        const posix_spawn_file_actions_t *,
+        const posix_spawnattr_t *,
+        char * const argv[], char * const envp[]) = dlsym(RTLD_NEXT, "posix_spawnp");
+    char buf[PATH_MAX];
+    return posix_spawnp_real(pid, rewrite(path, buf), file_actions, attrp, argv, envp);
+}
+
 int execv(const char *path, char *const argv[])
 {
     int (*execv_real) (const char *path, char *const argv[]) = dlsym(RTLD_NEXT, "execv");
