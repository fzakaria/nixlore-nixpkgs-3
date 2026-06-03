From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] gollum: pin to ruby 3.4
Date: Wed, 03 Jun 2026 06:03:49 +0000
Message-ID: <527421.patch.c63ad870fd16@nixpkgs.nixlore.dev>
In-Reply-To: <527421@nixpkgs.nixlore.dev>
References: <527421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527421/commits/c63ad870fd1655774591cb9df53a5f2b478a25e9
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gollum/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/go/gollum/package.nix b/pkgs/by-name/go/gollum/package.nix
index a574ba1ae073..348ec6ef1d12 100644
--- a/pkgs/by-name/go/gollum/package.nix
+++ b/pkgs/by-name/go/gollum/package.nix
@@ -2,7 +2,7 @@
   lib,
   bundlerApp,
   bundlerUpdateScript,
-  ruby,
+  ruby_3_4,
   makeWrapper,
   nixosTests,
 }:
@@ -11,7 +11,7 @@ bundlerApp {
   pname = "gollum";
   exes = [ "gollum" ];
 
-  inherit ruby;
+  ruby = ruby_3_4;
   gemdir = ./.;
 
   nativeBuildInputs = [ makeWrapper ];
