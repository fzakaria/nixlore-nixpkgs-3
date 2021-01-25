From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dockerTools: Add `buildNixShellImage`
Date: Mon, 25 Jan 2021 21:16:40 +0000
Message-ID: <78967.rc564048640@nixpkgs.nixlore.dev>
In-Reply-To: <78967.rc374538048@nixpkgs.nixlore.dev>
References: <78967@nixpkgs.nixlore.dev> <78967.rc374538048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78967#discussion_r564048640
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
> @@ -886,4 +888,70 @@ rec {
> [...]
> +    # Extra bash commands to execute when the image is ran
> +    , extraInit ? ""
> +    }:
> +    # Remove once https://github.com/NixOS/nixpkgs/pull/77952 is merged
> +    let
> +
> +      finalDrv = drv.overrideAttrs (old: {
> +        nativeBuildInputs = old.nativeBuildInputs or [] ++ extraPackages;

Thinking about this again, I feel like `extraPackages` should be removed, because people can just use `.overrideAttrs` on the derivation they pass in instead.

Similarly, I don't think an `env` is needed, because this can also be achieved by setting that in the derivation in multiple ways already:
```nix
{
  VAR = "VAL";
  shellHook = ''
    export VAR=VAL
  '';
}
```

I think the idea of passing through `contents` is a good one though, I'll change it as such
