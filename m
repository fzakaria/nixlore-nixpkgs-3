From: "qolii" <qoli@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Address more review feedback.
Date: Sat, 20 Oct 2018 00:52:58 +0000
Message-ID: <48728.patch.c0d90b57d68e@nixpkgs.nixlore.dev>
In-Reply-To: <48728@nixpkgs.nixlore.dev>
References: <48728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48728/commits/c0d90b57d68e8973c4bd94244cac0bf07a0368ff
X-GitHub-Login: qolii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/eternal-terminal.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/eternal-terminal.nix b/nixos/modules/services/networking/eternal-terminal.nix
index 1d2dc5d23b97..be7337ece7e4 100644
--- a/nixos/modules/services/networking/eternal-terminal.nix
+++ b/nixos/modules/services/networking/eternal-terminal.nix
@@ -77,7 +77,7 @@ in
 
             [Debug]
             verbose = ${toString cfg.verbosity}
-            silent = ${if cfg.silent then "true" else "false"}
+            silent = ${if cfg.silent then "1" else "0"}
             logsize = ${toString cfg.logSize}
           ''}";
           Restart = "on-failure";
