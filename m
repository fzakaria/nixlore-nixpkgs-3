From: "Luc Perkins" <lucperkins@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/haveged: remove unknown syscall newuname
Date: Tue, 29 Dec 2026 16:56:24 +0000
Message-ID: <609013.patch.1b0b7cf02685@nixpkgs.nixlore.dev>
In-Reply-To: <609013@nixpkgs.nixlore.dev>
References: <609013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609013/commits/1b0b7cf02685aa88180a01e8d36d26926b7def67
X-GitHub-Login: lucperkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.6)
---
 nixos/modules/services/security/haveged.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/services/security/haveged.nix b/nixos/modules/services/security/haveged.nix
index 3e0a9f224cc8..c375dd282a12 100644
--- a/nixos/modules/services/security/haveged.nix
+++ b/nixos/modules/services/security/haveged.nix
@@ -78,7 +78,6 @@ in
         SystemCallArchitectures = "native";
         SystemCallFilter = [
           "@system-service"
-          "newuname"
           "~@mount"
         ];
         SystemCallErrorNumber = "EPERM";
