From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rappel: init at unstable-2019-07-08
Date: Sat, 07 Sep 2019 23:50:09 +0000
Message-ID: <68282.rc321986735@nixpkgs.nixlore.dev>
In-Reply-To: <68282.rc321981970@nixpkgs.nixlore.dev>
References: <68282@nixpkgs.nixlore.dev> <68282.rc321981970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68282#discussion_r321986735
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/rappel/default.nix b/pkgs/development/misc/rappel/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  nativeBuildInputs = [ clang ];
> +
> +  makeFlags = "CC=clang";
> +
> +  installPhase = ''
> +    make
> +    cp -r bin $out/
> +  '';

>     1. I expected the hooks to be implicitly run.

No, generally this is to enable for people to take the current derivation and add those phases manually. (which may be a little future proofing). Generally this is applicable when making something like `buildPythonPackage`, because many people want to run those hooks.
>     2. I do not do declare them. Do they have a default behavior?

They are empty by default, they are meant used by people using your package. I can only think of an override being useful here.
