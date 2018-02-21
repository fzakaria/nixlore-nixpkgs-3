From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] haxor-news: Add missing check input
Date: Wed, 21 Feb 2018 14:00:13 +0000
Message-ID: <35274.patch.59e2f924f28d@nixpkgs.nixlore.dev>
In-Reply-To: <35274@nixpkgs.nixlore.dev>
References: <35274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35274/commits/59e2f924f28dcf2fb39c8160bde0ed752866e1bf
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/haxor-news/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/haxor-news/default.nix b/pkgs/applications/misc/haxor-news/default.nix
index c82e5026ff18..f612254aabef 100644
--- a/pkgs/applications/misc/haxor-news/default.nix
+++ b/pkgs/applications/misc/haxor-news/default.nix
@@ -20,7 +20,7 @@ buildPythonApplication rec {
     six
   ];
 
-  checkInputs = [ mock ];
+  checkInputs = [ mock pexpect ];
 
   checkPhase = ''
     ${python.interpreter} -m unittest discover -s tests -v
