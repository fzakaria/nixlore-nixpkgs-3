From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [RDY] networkmanager: enrich dispatcher PATH
Date: Mon, 21 May 2018 09:18:46 +0000
Message-ID: <39142.rc189536605@nixpkgs.nixlore.dev>
In-Reply-To: <39142.patch.f0980c40c135@nixpkgs.nixlore.dev>
References: <39142@nixpkgs.nixlore.dev> <39142.patch.f0980c40c135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39142#discussion_r189536605
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/networkmanager.nix b/nixos/modules/services/networking/networkmanager.nix
> @@ -224,21 +224,22 @@ in {
>        };
>  
>        dispatcherScripts = mkOption {
> +        example = [ {
> +              source = pkgs.writeText "upHook" ''
> +

Almost good now! Except that `pkgs.writeText` will get executed/evaluated on manual build...
You can see yourself what happens: `nix-build nixos/release.nix -A manual.x86_64-linux` && `firefox .../share/doc/nixos/index.html`
```
networking.networkmanager.dispatcherScripts

    A list of scripts which will be executed in response to network events.

    Type: list of submodules

    Default: [ ]

    Example: [ { source = (build of upHook); type = "basic"; } ]

    Declared by:
    <nixpkgs/nixos/modules/services/networking/networkmanager.nix> 
```
This is why for any nontrivial types you have to set plaintext `literalExample` instead of `example`.
