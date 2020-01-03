From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Apply `disabledModules` recursively
Date: Fri, 03 Jan 2020 10:49:34 +0000
Message-ID: <76857.rc362769126@nixpkgs.nixlore.dev>
In-Reply-To: <76857.patch.de5f73d434dd@nixpkgs.nixlore.dev>
References: <76857@nixpkgs.nixlore.dev> <76857.patch.de5f73d434dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76857#discussion_r362769126
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/default.nix b/lib/default.nix
> @@ -101,16 +101,16 @@ let
>        cleanSource sourceByRegex sourceFilesBySuffices
>        commitIdFromGitRepo cleanSourceWith pathHasContext
>        canCleanSource;
> -    inherit (modules) evalModules closeModules unifyModuleSyntax
> -      applyIfFunction mergeModules
> +    inherit (modules) evalModules collectModules unifyModuleSyntax
> +      fullyUnifyModuleSyntax applyIfFunction mergeModules

I don't think we should reexport these functions.
