From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Normalize bootstrapping
Date: Fri, 13 Jan 2017 18:16:21 +0000
Message-ID: <21415.rc96043664@nixpkgs.nixlore.dev>
In-Reply-To: <21415.rc96040950@nixpkgs.nixlore.dev>
References: <21415@nixpkgs.nixlore.dev> <21415.rc96040950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21415#discussion_r96043664
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/cross/default.nix b/pkgs/stdenv/cross/default.nix
> @@ -1,35 +1,48 @@
> [...]
> -  vanillaStdenv = (import ../. {
> -    inherit lib allPackages system platform;
> +let
> +  bootStages = import ../. {
> +    inherit lib system platform;
>      crossSystem = null;
> -    # Ignore custom stdenvs when cross compiling for compatability
> +    # Remove config.replaceStdenv to ensure termination.

Ooops, old comment should still be there, bad copy paste from `custom/default.nix`
