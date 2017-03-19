From: "neeasade" <nathanisom27@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] bevelbar: init at 16.11
Date: Sun, 19 Mar 2017 19:15:34 +0000
Message-ID: <24072.patch.21d768763a7b@nixpkgs.nixlore.dev>
In-Reply-To: <24072@nixpkgs.nixlore.dev>
References: <24072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24072/commits/21d768763a7ba3304657527fe4192e24aeb97ac9
X-GitHub-Login: neeasade
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../window-managers/bevelbar/default.nix      | 26 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/applications/window-managers/bevelbar/default.nix

diff --git a/pkgs/applications/window-managers/bevelbar/default.nix b/pkgs/applications/window-managers/bevelbar/default.nix
new file mode 100644
index 000000000000..f75c6005b5ae
--- /dev/null
+++ b/pkgs/applications/window-managers/bevelbar/default.nix
@@ -0,0 +1,26 @@
+{ stdenv, fetchurl, libX11, libXrandr, libXft }:
+
+stdenv.mkDerivation rec {
+  name = "${repo}-${version}";
+  version = "16.11";
+  repo = "bevelbar";
+  repoOwner = "vain";
+
+  src = fetchurl {
+    url = "https://github.com/${repoOwner}/${repo}/archive/v${version}.tar.gz";
+    sha256 = "0pxj54qkw2nsci6x36my47n555d23618h8gzmim4djdyw1yybd0n";
+  };
+
+  buildInputs = [ libX11 libXrandr libXft ];
+
+  makeFlags = [ "prefix=$(out)" ];
+  installFlags = [ "prefix=$(out)" ];
+
+  meta = with stdenv.lib; {
+    description = "An X11 status bar with fancy schmancy 1985-ish beveled borders";
+    homepage = "https://github.com/${repoOwner}/${repo}";
+    license = licenses.mit;
+    platforms = platforms.all;
+    maintainers = [ maintainers.neeasade ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 014eb5d96d17..6fcf9d4fcdd8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12812,6 +12812,8 @@ with pkgs;
     guile = guile_1_8;
   };
 
+  bevelbar = callPackage ../applications/window-managers/bevelbar { };
+
   bibletime = callPackage ../applications/misc/bibletime { };
 
   bitkeeper = callPackage ../applications/version-management/bitkeeper {
