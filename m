From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 086/100] php: Disable bindnow hardening flag
Date: Tue, 09 Feb 2016 15:48:03 +0000
Message-ID: <12895.patch.a56d90efda33@nixpkgs.nixlore.dev>
In-Reply-To: <12895@nixpkgs.nixlore.dev>
References: <12895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12895/commits/a56d90efda33d613a71d8ec7fcf3dadf0fff1be8
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes dynamic linking against i.e. mysql.
---
 pkgs/development/interpreters/php/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/interpreters/php/default.nix b/pkgs/development/interpreters/php/default.nix
index 91beac4cd285..6fe6b18e0bff 100644
--- a/pkgs/development/interpreters/php/default.nix
+++ b/pkgs/development/interpreters/php/default.nix
@@ -250,6 +250,7 @@ let
       };
 
       hardeningEnable = [ "pie" ];
+      hardeningDisable = [ "bindnow" ];
 
       configurePhase = ''
         # Don't record the configure flags since this causes unnecessary
