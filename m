From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Remove `environment.shellInit` option
Date: Mon, 27 Jan 2014 00:03:09 +0000
Message-ID: <1609.patch.8d07669c09cb@nixpkgs.nixlore.dev>
In-Reply-To: <1609@nixpkgs.nixlore.dev>
References: <1609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1609/commits/8d07669c09cb3e6befbede51f831195bd48352d0
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `environment.shellInit` option is supposed to contain initialization
settings for all invocations of all shells. However, not all shells
support global initialization settings for all types of invocation.
Notably, bash does not support this option. Shell-agnostic settings
should go in `environment.loginShellInit` or
`environment.interactiveShellInit` instead.
---
 nixos/modules/config/shells-environment.nix | 10 ----------
 1 file changed, 10 deletions(-)

diff --git a/nixos/modules/config/shells-environment.nix b/nixos/modules/config/shells-environment.nix
index 0b4f75a35216..2b4619bbc8dd 100644
--- a/nixos/modules/config/shells-environment.nix
+++ b/nixos/modules/config/shells-environment.nix
@@ -78,16 +78,6 @@ in
       type = types.lines;
     };
 
-    environment.shellInit = mkOption {
-      default = "";
-      description = ''
-        Shell script code called during shell initialisation.
-        This code is asumed to be shell-independent, which means you should
-        stick to pure sh without sh word split.
-      '';
-      type = types.lines;
-    };
-
     environment.loginShellInit = mkOption {
       default = "";
       description = ''
