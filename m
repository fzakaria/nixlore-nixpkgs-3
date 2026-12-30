From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] unpackerr: 0.16.1 -> 1.1.1, nixos/unpackerr: configure via environment variables
Date: Wed, 30 Dec 2026 23:38:12 +0000
Message-ID: <581672.rc5104215787@nixpkgs.nixlore.dev>
In-Reply-To: <581672.rc5103504007@nixpkgs.nixlore.dev>
References: <581672@nixpkgs.nixlore.dev> <581672.rc5103504007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581672#discussion_r5104215787
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230233812.Q57VK-RAq8XNLhF22A_7fT6uGChFEAu9BBx3Gmua_Sk@z>

> diff --git a/nixos/modules/services/misc/unpackerr.nix b/nixos/modules/services/misc/unpackerr.nix
> @@ -1,102 +1,221 @@
> [...]
>  {
>    options = {
>      services.unpackerr = {
>        enable = mkEnableOption "Unpackerr";
>  
>        settings = mkOption {
> -        type = configFormat.type;
> +        type = submodule {

I think the other option if you want to maintain the toml is you could have a pre-exec that merges the current config with the nixpkgs one (nixpkgs overwrites elements in the current config). There is likely a tool that would merge them but it might cause unexpected effects.

My personal preference is that we do as little magic for the user as possible, which would put me in the "explicit env vars" camp. Since this is a 1.x upgrade I agree this is definitely the time to break the user if we're going to do it. I think the code you have here is workable, but I worry about the maintainability of it.

The manual's section on [program settings](https://nixos.org/manual/nixos/unstable/#sec-settings-options) doesn't really take a stance here, so as the contributor/maintainer/what-have-you, I'll leave it up to you for what's in the best interest of your users.
