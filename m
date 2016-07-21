From: "Jun Hao" <jun_hao@aol.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tmux: remove bin output to avoid cycle reference on OSX. fix #17092
Date: Thu, 21 Jul 2016 04:32:07 +0000
Message-ID: <17138.patch.5535d9439415@nixpkgs.nixlore.dev>
In-Reply-To: <17138@nixpkgs.nixlore.dev>
References: <17138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17138/commits/5535d9439415454abe00589bd7575b61e7fbb8db
X-GitHub-Login: j-hao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/tmux/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/tmux/default.nix b/pkgs/tools/misc/tmux/default.nix
index feff4b56ed72..ccecd819948a 100644
--- a/pkgs/tools/misc/tmux/default.nix
+++ b/pkgs/tools/misc/tmux/default.nix
@@ -15,7 +15,7 @@ stdenv.mkDerivation rec {
   name = "tmux-${version}";
   version = "2.2";
 
-  outputs = [ "out" "bin" "man" ];
+  outputs = [ "out" "man" ];
 
   src = fetchFromGitHub {
     owner = "tmux";
