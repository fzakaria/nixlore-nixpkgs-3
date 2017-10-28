From: "Ben Gamari" <ben@smart-cactus.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 071/100] util-linux: A bit of cleanup
Date: Sat, 28 Oct 2017 00:07:26 +0000
Message-ID: <30882.patch.1955e2f6b405@nixpkgs.nixlore.dev>
In-Reply-To: <30882@nixpkgs.nixlore.dev>
References: <30882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30882/commits/1955e2f6b405ad546079ee83f93d72647af39910
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously cross-compilation broke; apparently the --with-systemdsystemunitdir
flag wasn't making it to configure. I don't know why, but this cleanup seems to
fix it.
---
 pkgs/os-specific/linux/util-linux/default.nix | 16 ++++++----------
 1 file changed, 6 insertions(+), 10 deletions(-)

diff --git a/pkgs/os-specific/linux/util-linux/default.nix b/pkgs/os-specific/linux/util-linux/default.nix
index e8a2b3428496..65135f710804 100644
--- a/pkgs/os-specific/linux/util-linux/default.nix
+++ b/pkgs/os-specific/linux/util-linux/default.nix
@@ -28,15 +28,6 @@ in stdenv.mkDerivation rec {
       --replace "/bin/umount" "$out/bin/umount"
   '';
 
-  crossAttrs = {
-    # Work around use of `AC_RUN_IFELSE'.
-    preConfigure = "export scanf_cv_type_modifier=ms";
-  };
-
-  preConfigure = lib.optionalString (systemd != null) ''
-    configureFlags+=" --with-systemd --with-systemdsystemunitdir=$bin/lib/systemd/system/"
-  '';
-
   # !!! It would be better to obtain the path to the mount helpers
   # (/sbin/mount.*) through an environment variable, but that's
   # somewhat risky because we have to consider that mount can setuid
@@ -49,7 +40,12 @@ in stdenv.mkDerivation rec {
     "--enable-fs-paths-default=/run/wrappers/bin:/var/run/current-system/sw/bin:/sbin"
     "--disable-makeinstall-setuid" "--disable-makeinstall-chown"
   ]
-    ++ lib.optional (ncurses == null) "--without-ncurses";
+    ++ lib.optional (ncurses == null) "--without-ncurses"
+    ++ lib.optional (systemd != null) "--with-systemd --with-systemdsystemunitdir=$bin/lib/systemd/system/"
+    ++ lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [
+      # Work around use of `AC_RUN_IFELSE'.
+      "scanf_cv_type_modifier=ms"
+    ];
 
   makeFlags = "usrbin_execdir=$(bin)/bin usrsbin_execdir=$(bin)/sbin";
 
