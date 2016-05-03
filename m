From: "Sebastian Gniazdowski" <sgniazdowski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] zsh-navigation-tools: install all files
Date: Tue, 03 May 2016 12:05:05 +0000
Message-ID: <15187.patch.8ebae7fc3c86@nixpkgs.nixlore.dev>
In-Reply-To: <15187@nixpkgs.nixlore.dev>
References: <15187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15187/commits/8ebae7fc3c861e76f720838910d8f268ed60a030
X-GitHub-Login: psprint
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/zsh-navigation-tools/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/tools/misc/zsh-navigation-tools/default.nix b/pkgs/tools/misc/zsh-navigation-tools/default.nix
index 8074f78db50b..499dccdb19d2 100644
--- a/pkgs/tools/misc/zsh-navigation-tools/default.nix
+++ b/pkgs/tools/misc/zsh-navigation-tools/default.nix
@@ -15,8 +15,11 @@ stdenv.mkDerivation rec {
 
   installPhase = ''
     mkdir -p $out/share/zsh/site-functions/
+    cp zsh-navigation-tools.plugin.zsh $out/share/zsh/site-functions/
     cp n-* $out/share/zsh/site-functions/
     cp znt-* $out/share/zsh/site-functions/
+    mkdir -p $out/share/zsh/site-functions/.config/znt
+    cp .config/znt/n-* $out/share/zsh/site-functions/.config/znt
   '';
 
   meta = with stdenv.lib; {
