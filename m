From: "Stephen Stubbs" <stubbsstephen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rea: fix skill generation with Node.js 24
Date: Sat, 26 Dec 2026 12:26:32 +0000
Message-ID: <607619.patch.71e646bddc1a@nixpkgs.nixlore.dev>
In-Reply-To: <607619@nixpkgs.nixlore.dev>
References: <607619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607619/commits/71e646bddc1a670ee43589d73be1487cb7b5af74
X-GitHub-Login: stephenstubbs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenCode (OpenAI GPT-6.3 Astra)
---
 pkgs/by-name/re/rea/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/re/rea/package.nix b/pkgs/by-name/re/rea/package.nix
index c3a4bda9392f..97f19bbd6fca 100644
--- a/pkgs/by-name/re/rea/package.nix
+++ b/pkgs/by-name/re/rea/package.nix
@@ -7,7 +7,7 @@
   installAgentSkills,
   installShellFiles,
   nix-update-script,
-  nodejs,
+  nodejs_24,
   procps,
   versionCheckHook,
 }:
@@ -40,7 +40,7 @@ buildNpmPackage (finalAttrs: {
     hash = "sha256-nwvTyF9j/Hpo4H+F8xwiWxJoEsqwXTzWeMs17fr4VmU=";
   };
 
-  inherit nodejs;
+  nodejs = nodejs_24;
   npmDepsHash = "sha256-XxeR0aO5B4ADtqOnBKIIGjxDKYliR6fbGDpkKAUGqTs=";
 
   # Frida's install script downloads a native binding. Preserve the locked
