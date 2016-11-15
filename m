From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] service-wrapper: init at 16.04.0
Date: Tue, 15 Nov 2016 08:57:26 +0000
Message-ID: <20423.rc87971467@nixpkgs.nixlore.dev>
In-Reply-To: <20423.patch.18188947fa36@nixpkgs.nixlore.dev>
References: <20423@nixpkgs.nixlore.dev> <20423.patch.18188947fa36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20423#discussion_r87971467
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/service-wrapper/default.nix b/pkgs/os-specific/linux/service-wrapper/default.nix
> @@ -0,0 +1,280 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  name = "service-wrapper-${version}";
> +  version = "16.04.0"; # Ajar to Ubuntu Release
> +
> +  inherit src;
> +
> +  unpackCmd = ''

unpackCmd, dontBuild, installPhase and postFixup can be replaced by single phase - `buildCommand`

But in that case you probably would find it better to use `lib.runCommand` or `lib.writeScriptBin`
