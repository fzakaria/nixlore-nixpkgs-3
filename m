From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] aalib: propagate ncurses dep
Date: Mon, 22 Jan 2018 22:20:08 +0000
Message-ID: <34168.patch.c4fee316c04d@nixpkgs.nixlore.dev>
In-Reply-To: <34168@nixpkgs.nixlore.dev>
References: <34168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34168/commits/c4fee316c04da2c14ec02f09366ac50e50a13d8a
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/aalib/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/aalib/default.nix b/pkgs/development/libraries/aalib/default.nix
index 69d736d44768..607b86d3f052 100644
--- a/pkgs/development/libraries/aalib/default.nix
+++ b/pkgs/development/libraries/aalib/default.nix
@@ -23,7 +23,7 @@ stdenv.mkDerivation {
     )
   '';
 
-  buildInputs = [ ncurses ];
+  propagatedBuildInputs = [ ncurses ];
 
   configureFlags = "--without-x --with-ncurses=${ncurses.dev}";
 
