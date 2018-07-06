From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Introduce "wrapCommand" builder
Date: Fri, 06 Jul 2018 05:07:04 +0000
Message-ID: <43074.rc200550280@nixpkgs.nixlore.dev>
In-Reply-To: <43074.rc200546204@nixpkgs.nixlore.dev>
References: <43074@nixpkgs.nixlore.dev> <43074.rc200546204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43074#discussion_r200550280
X-GitHub-Login: wmertens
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

Come to think of it, shouldn't `${args[@]}` also be in double quotes (I'm assuming that will work like `"$@"` then)?

Otherwise you can't pass arguments with spaces to `makeWrapper`. But that would mean you also have to go split all the arguments you have in all the `makeWrapperArgs` into the individual words.
