From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Apply `disabledModules` recursively
Date: Fri, 03 Jan 2020 14:53:23 +0000
Message-ID: <76857.rc362836148@nixpkgs.nixlore.dev>
In-Reply-To: <76857.rc362769126@nixpkgs.nixlore.dev>
References: <76857@nixpkgs.nixlore.dev> <76857.rc362769126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76857#discussion_r362836148
X-GitHub-Login: infinisil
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

Sounds reasonable. Also they'll be available through `lib.modules.*` anyways
