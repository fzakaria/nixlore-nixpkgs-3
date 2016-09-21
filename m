From: "Ram Kromberg" <ramkromberg@mail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] utillinux: 2.28.1 -> 2.28.2
Date: Wed, 21 Sep 2016 22:02:43 +0000
Message-ID: <18826.patch.45be46d994a6@nixpkgs.nixlore.dev>
In-Reply-To: <18826@nixpkgs.nixlore.dev>
References: <18826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18826/commits/45be46d994a617ba4cbf6b9501d7cc11b81715ee
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/util-linux/default.nix | 11 +++----
 .../rtcwake-search-PATH-for-shutdown.patch    | 31 -------------------
 2 files changed, 5 insertions(+), 37 deletions(-)
 delete mode 100644 pkgs/os-specific/linux/util-linux/rtcwake-search-PATH-for-shutdown.patch

diff --git a/pkgs/os-specific/linux/util-linux/default.nix b/pkgs/os-specific/linux/util-linux/default.nix
index b777042d6011..76d38ebbca61 100644
--- a/pkgs/os-specific/linux/util-linux/default.nix
+++ b/pkgs/os-specific/linux/util-linux/default.nix
@@ -5,17 +5,13 @@ stdenv.mkDerivation rec {
   version = lib.concatStringsSep "." ([ majorVersion ]
     ++ lib.optional (patchVersion != "") patchVersion);
   majorVersion = "2.28";
-  patchVersion = "1";
+  patchVersion = "2";
 
   src = fetchurl {
     url = "mirror://kernel/linux/utils/util-linux/v${majorVersion}/${name}.tar.xz";
-    sha256 = "03xnaw3c7pavxvvh1vnimcr44hlhhf25whawiyv8dxsflfj4xkiy";
+    sha256 = "1kgh16j3ywzf5gdz4vq6v3dyc5qsi377p11clj9xxgi0dwa3g7dq";
   };
 
-  patches = [
-    ./rtcwake-search-PATH-for-shutdown.patch
-  ];
-
   outputs = [ "bin" "dev" "out" "man" ];
 
   #FIXME: make it also work on non-nixos?
@@ -24,6 +20,8 @@ stdenv.mkDerivation rec {
     substituteInPlace include/pathnames.h \
       --replace "/bin/login" "/run/current-system/sw/bin/login" \
       --replace "/sbin/shutdown" "/run/current-system/sw/bin/shutdown"
+    substituteInPlace sys-utils/rtcwake.c \
+      --replace "execv" "execvp"
   '';
 
   crossAttrs = {
@@ -41,6 +39,7 @@ stdenv.mkDerivation rec {
     --enable-mesg
     --disable-use-tty-group
     --enable-fs-paths-default=/var/setuid-wrappers:/var/run/current-system/sw/bin:/sbin
+    --localstatedir=/var
     ${if ncurses == null then "--without-ncurses" else ""}
     ${if systemd == null then "" else ''
       --with-systemd
diff --git a/pkgs/os-specific/linux/util-linux/rtcwake-search-PATH-for-shutdown.patch b/pkgs/os-specific/linux/util-linux/rtcwake-search-PATH-for-shutdown.patch
deleted file mode 100644
index 3615984ed0cb..000000000000
--- a/pkgs/os-specific/linux/util-linux/rtcwake-search-PATH-for-shutdown.patch
+++ /dev/null
@@ -1,31 +0,0 @@
-Search $PATH for the shutdown binary instead of hard-coding /sbin/shutdown,
-which isn't valid on NixOS (and a compatibility link on most other modern
-distros anyway).
-
-  -- nckx <tobias.geerinckx.rice@gmail.com>
-diff --git a/include/pathnames.h b/include/pathnames.h
-index de6a13c..0c1aeb9 100644
---- a/include/pathnames.h
-+++ b/include/pathnames.h
-@@ -50,7 +50,7 @@
- #define	_PATH_VAR_NOLOGIN	"/var/run/nologin"
- 
- #define _PATH_LOGIN		"/bin/login"
--#define _PATH_SHUTDOWN		"/sbin/shutdown"
-+#define _PATH_SHUTDOWN		"shutdown"
- 
- #define _PATH_TERMCOLORS_DIRNAME "terminal-colors.d"
- #define _PATH_TERMCOLORS_DIR	"/etc/" _PATH_TERMCOLORS_DIRNAME
-diff --git a/sys-utils/rtcwake.c b/sys-utils/rtcwake.c
-index 7c748dc..9a99a7c 100644
---- a/sys-utils/rtcwake.c
-+++ b/sys-utils/rtcwake.c
-@@ -575,7 +575,7 @@ int main(int argc, char **argv)
- 		arg[i++] = "now";
- 		arg[i]   = NULL;
- 		if (!ctl.dryrun) {
--			execv(arg[0], arg);
-+			execvp(arg[0], arg);
- 			warn(_("failed to execute %s"), _PATH_SHUTDOWN);
- 			rc = EXIT_FAILURE;
- 		}
