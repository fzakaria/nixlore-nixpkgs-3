From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Module system improvements for NixOS as a submodule
Date: Tue, 17 Dec 2019 14:32:39 +0000
Message-ID: <75031.rc358823493@nixpkgs.nixlore.dev>
In-Reply-To: <75031.rc358738804@nixpkgs.nixlore.dev>
References: <75031@nixpkgs.nixlore.dev> <75031.rc358738804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75031#discussion_r358823493
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -293,16 +282,19 @@ rec {
>               current option declaration as the file use for the submodule.  If the
>               submodule defines any filename, then we ignore the enclosing option file. */
>            options' = toList opt.options.options;
> +
> +          packSubmodule = file: m:

I don't want to inline because it would duplicate this three times. I was however able to push these definitions outside of `mergeOptionDecls` since they don't depend on any arguments, saving some thunks and memory. See https://github.com/NixOS/nixpkgs/pull/75031/commits/093768cc5464c654ecaa19fb19a8d6ad4b431a70
