From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Introduce "wrapCommand" builder
Date: Fri, 06 Jul 2018 22:16:15 +0000
Message-ID: <43074.rc200783022@nixpkgs.nixlore.dev>
In-Reply-To: <43074.rc200546204@nixpkgs.nixlore.dev>
References: <43074@nixpkgs.nixlore.dev> <43074.rc200546204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43074#discussion_r200783022
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders.nix b/pkgs/build-support/trivial-builders.nix
> @@ -206,4 +206,20 @@ rec {
> [...]
> +    (builtins.removeAttrs args ["version" "executable"]) // {
> +      nativeBuildInputs = [makeWrapper];
> +      # Pointless to do this on a remote machine.
> +      preferLocalBuild = true;
> +      allowSubstitutes = false;
> +    }) ''
> +      local -a args="($makeWrapperArgs)"
> +      makeWrapper ${executable} $out/bin/${name} ''${args[@]}

Yeah this is definitely good to do before merging - this is more of a proof of concept for now.
