From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Normalize bootstrapping
Date: Fri, 13 Jan 2017 18:00:01 +0000
Message-ID: <21415.rc96040950@nixpkgs.nixlore.dev>
In-Reply-To: <21415.patch.0f33b9f7f11e@nixpkgs.nixlore.dev>
References: <21415@nixpkgs.nixlore.dev> <21415.patch.0f33b9f7f11e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21415#discussion_r96040950
X-GitHub-Login: shlevy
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

No need to change this, but can you explain the termination issue when `replaceStdenv` is there?
