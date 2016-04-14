From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] gtk2: symlink lib/*/include
Date: Thu, 14 Apr 2016 00:59:56 +0000
Message-ID: <14676.patch.7b5131a7fabb@nixpkgs.nixlore.dev>
In-Reply-To: <14676@nixpkgs.nixlore.dev>
References: <14676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14676/commits/7b5131a7fabbc41150fd54fd4d12687f76308d9d
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gtk+/2.x.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/gtk+/2.x.nix b/pkgs/development/libraries/gtk+/2.x.nix
index d4d4cddb4023..1699ef67c1a5 100644
--- a/pkgs/development/libraries/gtk+/2.x.nix
+++ b/pkgs/development/libraries/gtk+/2.x.nix
@@ -42,6 +42,8 @@ stdenv.mkDerivation rec {
 
   postInstall = ''
     moveToOutput share/gtk-2.0/demo "$docdev"
+    mkdir "$dev/lib/gtk-2.0"
+    ln -s "$out/lib/gtk-2.0/include" "$dev/lib/gtk-2.0"
   '';
 
   passthru = {
