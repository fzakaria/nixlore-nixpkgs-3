From: "Travis B. Hartwell" <nafai@travishartwell.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] atom: update desktop file and remove unneeded lintian directory.
Date: Fri, 19 Jun 2015 21:36:18 +0000
Message-ID: <8421.patch.fd4c675c7746@nixpkgs.nixlore.dev>
In-Reply-To: <8421@nixpkgs.nixlore.dev>
References: <8421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8421/commits/fd4c675c7746e28d71e046e4c41b5ba1a585b21c
X-GitHub-Login: travisbhartwell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/atom/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/editors/atom/default.nix b/pkgs/applications/editors/atom/default.nix
index dc7975f5dcd5..fc2f9265ed67 100644
--- a/pkgs/applications/editors/atom/default.nix
+++ b/pkgs/applications/editors/atom/default.nix
@@ -31,7 +31,10 @@ in stdenv.mkDerivation rec {
   installPhase = ''
     mkdir -p $out
     ar p $src data.tar.gz | tar -C $out -xz ./usr
+    substituteInPlace $out/usr/share/applications/atom.desktop \
+      --replace /usr/share/atom $out/bin
     mv $out/usr/* $out/
+    rm -r $out/share/lintian
     rm -r $out/usr/
     patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
       $out/share/atom/atom
