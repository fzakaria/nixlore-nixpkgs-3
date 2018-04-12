From: "Yorick van Pelt" <yorick@yorickvanpelt.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] acme.sh: use libexec
Date: Thu, 12 Apr 2018 15:35:45 +0000
Message-ID: <38856.patch.7c96778cfac7@nixpkgs.nixlore.dev>
In-Reply-To: <38856@nixpkgs.nixlore.dev>
References: <38856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38856/commits/7c96778cfac7b48e9c5a79f88bd10c8fabdc3e4e
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/acme.sh/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/admin/acme.sh/default.nix b/pkgs/tools/admin/acme.sh/default.nix
index 346e863be1a0..00d8bdd3ef4c 100644
--- a/pkgs/tools/admin/acme.sh/default.nix
+++ b/pkgs/tools/admin/acme.sh/default.nix
@@ -13,9 +13,9 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ makeWrapper ];
 
   installPhase = ''
-    mkdir -p $out $out/bin $out/lib
+    mkdir -p $out $out/bin $out/libexec
     cp -R $src/* $_
-    makeWrapper $out/lib/acme.sh $out/bin/acme.sh \
+    makeWrapper $out/libexec/acme.sh $out/bin/acme.sh \
       --prefix PATH : "${lib.makeBinPath [ socat openssl curl iproute ]}"
   '';
 
