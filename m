From: "Karol Chmist" <karol@chmist.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Bloop: link bloop to blp
Date: Wed, 25 Mar 2020 14:12:16 +0000
Message-ID: <83361.patch.465b4787fb88@nixpkgs.nixlore.dev>
In-Reply-To: <83361@nixpkgs.nixlore.dev>
References: <83361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83361/commits/465b4787fb88b36897f6c1becb896a76ef4d8124
X-GitHub-Login: karolchmist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/build-managers/bloop/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/tools/build-managers/bloop/default.nix b/pkgs/development/tools/build-managers/bloop/default.nix
index ce656d4d78ff..1e75f043ce9e 100644
--- a/pkgs/development/tools/build-managers/bloop/default.nix
+++ b/pkgs/development/tools/build-managers/bloop/default.nix
@@ -67,6 +67,8 @@ stdenv.mkDerivation {
     chmod +x $out/bloop
     makeWrapper $out/bloop $out/bin/bloop \
       --prefix PATH : ${lib.makeBinPath [ python ]}
+
+    ln -s $out/bin/bloop $out/bin/blp
   '';
 
   meta = with stdenv.lib; {
