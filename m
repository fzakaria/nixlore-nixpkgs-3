From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dockerTools: Add `buildNixShellImage`
Date: Mon, 25 Jan 2021 22:32:52 +0000
Message-ID: <78967.rc564088941@nixpkgs.nixlore.dev>
In-Reply-To: <78967.patch.1d8ecd8c6925@nixpkgs.nixlore.dev>
References: <78967@nixpkgs.nixlore.dev> <78967.patch.1d8ecd8c6925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78967#discussion_r564088941
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
> @@ -886,4 +888,70 @@ rec {
> [...]
> +          else if builtins.isList value then toString (map stringValue value)
> +          else toString value;
> +      in lib.mapAttrsToList (name: value: "${name}=${stringValue value}") (finalDrv.drvAttrs // {
> +        # These are needed for stdenv setup to work
> +        NIX_STORE = "/nix/store";
> +        NIX_BUILD_TOP = "/home/build";
> +
> +        HOME = "/home";

I'd prefer `/home/user`, to match FHS expectations.
Also `/home/build` -> `/home/user/build`, etc.
