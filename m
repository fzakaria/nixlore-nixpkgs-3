From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/30] coltrane: pin to ruby 3.4
Date: Wed, 03 Jun 2026 06:03:50 +0000
Message-ID: <527421.patch.948908fdc46f@nixpkgs.nixlore.dev>
In-Reply-To: <527421@nixpkgs.nixlore.dev>
References: <527421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527421/commits/948908fdc46f7bf9735d622f164def06af2720e4
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/coltrane/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/co/coltrane/package.nix b/pkgs/by-name/co/coltrane/package.nix
index 10f8bf3d69c2..c64cd18647a8 100644
--- a/pkgs/by-name/co/coltrane/package.nix
+++ b/pkgs/by-name/co/coltrane/package.nix
@@ -1,11 +1,13 @@
 {
   lib,
   bundlerApp,
+  ruby_3_4,
   bundlerUpdateScript,
 }:
 
 bundlerApp {
   pname = "coltrane";
+  ruby = ruby_3_4;
   gemdir = ./.;
   exes = [ "coltrane" ];
 
