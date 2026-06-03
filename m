From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/30] hexapdf: pin to ruby 3.4
Date: Wed, 03 Jun 2026 06:03:56 +0000
Message-ID: <527421.patch.3862740c3329@nixpkgs.nixlore.dev>
In-Reply-To: <527421@nixpkgs.nixlore.dev>
References: <527421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527421/commits/3862740c33295d64477579976e1645658f3133ab
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/hexapdf/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/he/hexapdf/package.nix b/pkgs/by-name/he/hexapdf/package.nix
index 849d4bbd46b4..387a8e629583 100644
--- a/pkgs/by-name/he/hexapdf/package.nix
+++ b/pkgs/by-name/he/hexapdf/package.nix
@@ -2,14 +2,14 @@
   lib,
   bundlerApp,
   bundlerUpdateScript,
-  ruby,
+  ruby_3_4,
 }:
 
 bundlerApp {
   pname = "hexapdf";
   exes = [ "hexapdf" ];
 
-  inherit ruby;
+  ruby = ruby_3_4;
   gemdir = ./.;
 
   passthru.updateScript = bundlerUpdateScript "hexapdf";
