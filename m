From: "otakutyrant" <otakutyrant@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kitty: remove ncurses.dev from the wrapper PATH
Date: Mon, 21 Dec 2026 10:12:55 +0000
Message-ID: <605411.patch.80d0d17350f1@nixpkgs.nixlore.dev>
In-Reply-To: <605411@nixpkgs.nixlore.dev>
References: <605411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605411/commits/80d0d17350f14129adadbc27c3d5c1502ac57ed6
X-GitHub-Login: otakutyrant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-6)
Assisted-by: OpenCode (DeepSeek V4.1 Flash)
---
 pkgs/by-name/ki/kitty/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ki/kitty/package.nix b/pkgs/by-name/ki/kitty/package.nix
index 4a4bcbce4037..5e1601af3530 100644
--- a/pkgs/by-name/ki/kitty/package.nix
+++ b/pkgs/by-name/ki/kitty/package.nix
@@ -306,7 +306,6 @@ buildPythonApplication rec {
     wrapProgram $(realpath "$out/bin/kitty") --suffix PATH : "$out/bin:${
       lib.makeBinPath [
         imagemagick
-        ncurses.dev
         shader-slang
       ]
     }"
