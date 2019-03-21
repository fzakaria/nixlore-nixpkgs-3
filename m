From: "linarcx" <linarcx@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] la-capitaine-icon-theme: init at 0.6.1
Date: Thu, 21 Mar 2019 17:35:20 +0000
Message-ID: <58064.patch.1cce9969fe97@nixpkgs.nixlore.dev>
In-Reply-To: <58064@nixpkgs.nixlore.dev>
References: <58064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58064/commits/1cce9969fe97c9fe0a2ebf112a660ae7a2237b72
X-GitHub-Login: LinArcX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../icons/la-capitaine-icon-theme/default.nix | 30 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/data/icons/la-capitaine-icon-theme/default.nix

diff --git a/pkgs/data/icons/la-capitaine-icon-theme/default.nix b/pkgs/data/icons/la-capitaine-icon-theme/default.nix
new file mode 100644
index 000000000000..1061b8df149b
--- /dev/null
+++ b/pkgs/data/icons/la-capitaine-icon-theme/default.nix
@@ -0,0 +1,30 @@
+{ stdenv, fetchFromGitHub }:
+
+stdenv.mkDerivation rec {
+  name = "la-capitaine-icon-theme";
+  version = "0.6.1";
+
+  src = fetchFromGitHub {
+    owner = "keeferrourke";
+    repo = "la-capitaine-icon-theme";
+    rev = "v${version}";
+    sha256 = "0cm2scrcg5h45y56h822ywyvfzns1x4wf3gqq96cwb22dc7ny1g9";
+  };
+
+  postPatch = ''
+    rm configure
+  '';
+
+  installPhase = ''
+     mkdir -p $out/share/icons/la-capitaine-icon-theme
+     mv ./* $out/share/icons/la-capitaine-icon-theme
+  '';
+
+  meta = with stdenv.lib; {
+    description = "La Capitaine is an icon pack designed to integrate with most desktop environments. The set of icons takes inspiration from the latest iterations of macOS and Google's Material Design.";
+    homepage = https://github.com/keeferrourke/la-capitaine-icon-theme;
+    license = licenses.gpl3;
+    maintainers = [ maintainers.linarcx ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 81a1b4b0f68a..d13e62304d06 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3752,6 +3752,8 @@ in
 
   k6 = callPackage ../development/tools/k6 { };
 
+  la-capitaine-icon-theme = callPackage ../data/icons/la-capitaine-icon-theme { };
+
   ldc = callPackage ../development/compilers/ldc { };
 
   lbreakout2 = callPackage ../games/lbreakout2 { };
