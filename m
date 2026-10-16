From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/t3code: init
Date: Fri, 16 Oct 2026 08:47:42 +0000
Message-ID: <566470.rc4292637479@nixpkgs.nixlore.dev>
In-Reply-To: <566470.patch.75d2c513797d@nixpkgs.nixlore.dev>
References: <566470@nixpkgs.nixlore.dev> <566470.patch.75d2c513797d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566470#discussion_r4292637479
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261016084742.GV42iMb_CB2XDUuvuv3yR1wSBgO2lGnE5Si3E35vLw4@z>

> diff --git a/pkgs/by-name/t3/t3code/package.nix b/pkgs/by-name/t3/t3code/package.nix
> @@ -3,6 +3,7 @@
>    callPackage,
>    symlinkJoin,
>    makeBinaryWrapper,
> +  nixosTests,
>    enableAzureDevOps ? false,

T3 Code 0.0.45 shows Forgejo pull requests, such as Codeberg's, through `fj` 0.6 or later or `tea` 0.16 or later, but these flags have no counterpart for them like `enableGitHub` and `enableGitLab`.  Installing `forgejo-cli` as a system or user package works, since T3 Code merges the PATH of the user's login shell at startup, but an `enableForgejo` flag would bundle it the way the other providers' CLIs are bundled.  On top of #555814:

```diff
--- a/pkgs/by-name/t3/t3code-cli/package.nix
+++ b/pkgs/by-name/t3/t3code-cli/package.nix
@@ -19,2 +19,4 @@
   cursor-cli,
+  enableForgejo ? false,
+  forgejo-cli,
   enableGitHub ? true,
@@ -44,2 +46,3 @@ let
     ++ lib.optionals enableCursorCli [ cursor-cli ]
+    ++ lib.optionals enableForgejo [ forgejo-cli ]
     ++ lib.optionals enableGitHub [ gh ]
--- a/pkgs/by-name/t3/t3code-desktop/package.nix
+++ b/pkgs/by-name/t3/t3code-desktop/package.nix
@@ -15,2 +15,3 @@
   enableCursorCli ? false,
+  enableForgejo ? false,
   enableGitHub ? true,
@@ -35,2 +36,3 @@ let
       enableCursorCli
+      enableForgejo
       enableGitHub
```

With it, `services.t3code.package = pkgs.t3code-cli.override { enableForgejo = true; };` is enough.  It could go in this PR or in a follow-up, whichever you prefer.
