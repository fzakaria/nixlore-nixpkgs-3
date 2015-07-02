From: "Asko Soukka" <asko.soukka@iki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] texLiveAuctex: init at 11.88
Date: Thu, 02 Jul 2015 23:58:47 +0000
Message-ID: <8609.patch.f162946e1813@nixpkgs.nixlore.dev>
In-Reply-To: <8609@nixpkgs.nixlore.dev>
References: <8609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8609/commits/f162946e1813195076dbdb8f4f059fdbe002e7fe
X-GitHub-Login: datakurre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/typesetting/tex/texlive/auctex.nix | 13 +++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 15 insertions(+)
 create mode 100644 pkgs/tools/typesetting/tex/texlive/auctex.nix

diff --git a/pkgs/tools/typesetting/tex/texlive/auctex.nix b/pkgs/tools/typesetting/tex/texlive/auctex.nix
new file mode 100644
index 000000000000..8c165a28bffb
--- /dev/null
+++ b/pkgs/tools/typesetting/tex/texlive/auctex.nix
@@ -0,0 +1,13 @@
+{ lib, auctex }:
+lib.overrideDerivation auctex (x: {
+  preConfigure = ''
+    mkdir -p $out/texmf-dist
+  '';
+  configureFlags = [
+    "--with-lispdir=\${out}/share/emacs/site-lisp"
+    "--with-texmf-dir=\${out}/texmf-dist"
+  ];
+  postInstall = ''
+    ln -s $out/share/info $out/
+  '';
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2350118b810a..c31ac10f548e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15108,6 +15108,8 @@ let
     inherit texLive unzip;
   };
 
+  texLiveAuctex = callPackage ../tools/typesetting/tex/texlive/auctex.nix { };
+
   thermald = callPackage ../tools/system/thermald { };
 
   thinkfan = callPackage ../tools/system/thinkfan { };
