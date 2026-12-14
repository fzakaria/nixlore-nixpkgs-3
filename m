From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mago: 1.59.0 -> 1.66.2
Date: Mon, 14 Dec 2026 21:42:45 +0000
Message-ID: <588720.r6340124768@nixpkgs.nixlore.dev>
In-Reply-To: <588720@nixpkgs.nixlore.dev>
References: <588720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588720#pullrequestreview-6340124768
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214214245.qP0BXyN4betros8TPKUfepo_i_h4JM24SB9tBsiLIzo@z>

Both `staged_mode_honors_disabled_twig_and_excludes` and `staged_tools_keep_languages_and_working_copies_separate` need git.
```patch
diff --git a/pkgs/by-name/ma/mago/package.nix b/pkgs/by-name/ma/mago/package.nix
index f88a9063588e..c2db76ea079e 100644
--- a/pkgs/by-name/ma/mago/package.nix
+++ b/pkgs/by-name/ma/mago/package.nix
@@ -3,6 +3,7 @@
   lib,
   rustPackages_1_100,
   fetchFromGitHub,
+  gitMinimal,
   installShellFiles,
   pkg-config,
   openssl,
@@ -46,6 +47,8 @@ rustPackages_1_100.rustPlatform.buildRustPackage (finalAttrs: {
       --fish <("$out/bin/mago" generate-completions fish)
   '';
 
+  nativeCheckInputs = [ gitMinimal ];
+
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
 
```
