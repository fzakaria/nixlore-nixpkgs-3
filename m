From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dockerTools: Add `buildNixShellImage`
Date: Mon, 25 Jan 2021 23:19:18 +0000
Message-ID: <78967.rc564109111@nixpkgs.nixlore.dev>
In-Reply-To: <78967.rc564083259@nixpkgs.nixlore.dev>
References: <78967@nixpkgs.nixlore.dev> <78967.rc564083259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78967#discussion_r564109111
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
> @@ -886,4 +888,70 @@ rec {
> [...]
> +      config.Entrypoint = [ "${bashInteractive}/bin/bash" "--login" ];
> +      config.Env = let
> +        # We can't just use `toString` on all derivation attributes because that
> +        # would not put path literals in the closure. So we explicitly copy
> +        # those into the store here
> +        stringValue = value: if builtins.typeOf value == "path" then "${value}"
> +          else if builtins.isList value then toString (map stringValue value)
> +          else toString value;

Yeah, didn't want to bother with structuredAttrs, but I guess I can issue a warning when it's enabled
