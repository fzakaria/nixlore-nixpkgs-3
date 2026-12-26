From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixVersions.git: version-gate libgit2_2 override
Date: Sat, 26 Dec 2026 14:04:03 +0000
Message-ID: <606791.rc5060904304@nixpkgs.nixlore.dev>
In-Reply-To: <606791.rc5044835145@nixpkgs.nixlore.dev>
References: <606791@nixpkgs.nixlore.dev> <606791.rc5044835145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606791#discussion_r5060904304
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
> @@ -248,8 +248,9 @@ lib.makeExtensible (
>            src = removeFunctionalTests commonDisabledTests src;
>          }).overrideScope
>            (
> -            _: _: {
> -              libgit2 = pkgs.libgit2_2;
> +            finalScope: _: {
> +              libgit2 =
> +                if lib.versionAtLeast finalScope.version "2.37pre20261220" then pkgs.libgit2_2 else pkgs.libgit2;

No hack needed:
- https://github.com/NixOS/nixpkgs/pull/607650
