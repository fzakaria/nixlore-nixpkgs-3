From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Introduce "wrapCommand" builder
Date: Sun, 22 Jul 2018 06:17:25 +0000
Message-ID: <43074.rc204229211@nixpkgs.nixlore.dev>
In-Reply-To: <43074.patch.808c1f48778e@nixpkgs.nixlore.dev>
References: <43074@nixpkgs.nixlore.dev> <43074.patch.808c1f48778e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43074#discussion_r204229211
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders.nix b/pkgs/build-support/trivial-builders.nix
> @@ -206,20 +206,35 @@ rec {
> [...]
>        local -a args="($makeWrapperArgs)"
> -      makeWrapper ${executable} $out/bin/${name} ''${args[@]}
> -  '';
> +      makeWrapper ${executable} $out ''${args[@]}
> +    '';
>  
> +  # Build a tree from an attribute mapping of paths to files.
> +  buildTree = name: tree: args: runCommand name (args // {

This is `linkFarm` but then with a more convenient `tree` argument?
