From: "xeji" <xeji@cat3.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdeApplications.mbox-importer: fix hydra build
Date: Wed, 25 Apr 2018 21:40:12 +0000
Message-ID: <39508.patch.74d8daf2fdbe@nixpkgs.nixlore.dev>
In-Reply-To: <39508@nixpkgs.nixlore.dev>
References: <39508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39508/commits/74d8daf2fdbedd0fc5a5bcf39f5b6b3556f47e97
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

build failed with "log limit exceeded", disable verbose logging

(cherry picked from commit 223aad2053adb88e7ada0fc94f54a97c63249cb0)
---
 pkgs/applications/kde/mbox-importer.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/applications/kde/mbox-importer.nix b/pkgs/applications/kde/mbox-importer.nix
index aa637d440bd9..0704003353ae 100644
--- a/pkgs/applications/kde/mbox-importer.nix
+++ b/pkgs/applications/kde/mbox-importer.nix
@@ -14,7 +14,4 @@ mkDerivation {
   buildInputs = [
     akonadi akonadi-search kconfig kservice kio mailcommon mailimporter messagelib
   ];
-  preHook = ''
-    set -x
-  '';
 }
