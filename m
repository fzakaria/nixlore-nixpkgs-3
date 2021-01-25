From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dockerTools: Add `buildNixShellImage`
Date: Mon, 25 Jan 2021 22:07:54 +0000
Message-ID: <78967.rc564076831@nixpkgs.nixlore.dev>
In-Reply-To: <78967.patch.1d8ecd8c6925@nixpkgs.nixlore.dev>
References: <78967@nixpkgs.nixlore.dev> <78967.patch.1d8ecd8c6925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78967#discussion_r564076831
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
> @@ -886,4 +888,70 @@ rec {
> [...]
> +        # would not put path literals in the closure. So we explicitly copy
> +        # those into the store here
> +        stringValue = value: if builtins.typeOf value == "path" then "${value}"
> +          else if builtins.isList value then toString (map stringValue value)
> +          else toString value;
> +      in lib.mapAttrsToList (name: value: "${name}=${stringValue value}") (finalDrv.drvAttrs // {
> +        # These are needed for stdenv setup to work
> +        NIX_STORE = "/nix/store";

```suggestion
        NIX_STORE = builtins.storeDir;
```
