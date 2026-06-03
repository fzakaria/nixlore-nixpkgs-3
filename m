From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] ledger-web: use default ruby
Date: Wed, 03 Jun 2026 06:03:44 +0000
Message-ID: <527421.patch.8f4434273e76@nixpkgs.nixlore.dev>
In-Reply-To: <527421@nixpkgs.nixlore.dev>
References: <527421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527421/commits/8f4434273e76d9816dee99b4f43f471625fd091e
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/ledger-web/package.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/by-name/le/ledger-web/package.nix b/pkgs/by-name/le/ledger-web/package.nix
index e16fc4265a6c..6640606afd67 100644
--- a/pkgs/by-name/le/ledger-web/package.nix
+++ b/pkgs/by-name/le/ledger-web/package.nix
@@ -2,7 +2,6 @@
   lib,
   bundlerApp,
   bundlerUpdateScript,
-  ruby_3_4,
   withPostgresql ? true,
   libpq,
   withSqlite ? false,
@@ -14,9 +13,6 @@ bundlerApp {
   gemdir = ./.;
   exes = [ "ledger_web" ];
 
-  # "Source locally installed gems is ignoring... because it is missing extensions"
-  ruby = ruby_3_4;
-
   buildInputs = lib.optional withPostgresql libpq ++ lib.optional withSqlite sqlite;
 
   passthru.updateScript = bundlerUpdateScript "ledger-web";
