From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] gollum: pin to ruby 3.4
Date: Wed, 03 Jun 2026 06:03:49 +0000
Message-ID: <527421.patch.272c3c81204f@nixpkgs.nixlore.dev>
In-Reply-To: <527421@nixpkgs.nixlore.dev>
References: <527421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527421/commits/272c3c81204fb04cdb75d4e18fcd385bd1eb8e50
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260603060349.ZaEtxFosvK-ORuUXcDqphZXA3wpSSRYVS1yA2kBYlPY@z>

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
