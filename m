From: "Nicolas Pouillard" <nicolas.pouillard@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] python3Packages.trezor-agent: remove unused pinentry override
Date: Mon, 06 Jul 2026 07:37:02 +0000
Message-ID: <538899.patch.fb94993d0b5e@nixpkgs.nixlore.dev>
In-Reply-To: <538899@nixpkgs.nixlore.dev>
References: <538899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538899/commits/fb94993d0b5e0a651c6cebe3f781f06ae7a01cba
X-GitHub-Login: np
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260706073702.kJ_kyvJiVKKT_NroG2Z7-J5j_vrYiawlpuo3pjXjuU8@z>

The pinentry argument was removed from trezor-agent's default.nix
since pinentry handling belongs to libagent, not trezor-agent.
Clean up the corresponding callsite override.

Co-Authored-By: Claude Opus 4.6 <noreply@anthropic.com>
---
 pkgs/top-level/python-packages.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f4aac9b95c65..8072ad30ed7f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -21677,9 +21677,7 @@ self: super: with self; {
 
   trezor = callPackage ../development/python-modules/trezor { };
 
-  trezor-agent = callPackage ../development/python-modules/trezor-agent {
-    pinentry = pkgs.pinentry-curses;
-  };
+  trezor-agent = callPackage ../development/python-modules/trezor-agent { };
 
   trie = callPackage ../development/python-modules/trie { };
 
