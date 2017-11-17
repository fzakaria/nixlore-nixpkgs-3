From: "fusion809" <fusion809@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] runescape-launcher: init at 2.2.4, fixes #30582
Date: Fri, 17 Nov 2017 07:13:42 +0000
Message-ID: <31075.rc151616050@nixpkgs.nixlore.dev>
In-Reply-To: <31075.rc151531611@nixpkgs.nixlore.dev>
References: <31075@nixpkgs.nixlore.dev> <31075.rc151531611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31075#discussion_r151616050
X-GitHub-Login: fusion809
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/runescape-launcher/wrapper.nix b/pkgs/games/runescape-launcher/wrapper.nix
> @@ -0,0 +1,26 @@
> +{ stdenv, buildFHSUserEnv, runescape-launcher-runtime }:
> +
> +buildFHSUserEnv rec {
> +  name = "runescape-launcher-wrapper-${runescape-launcher-runtime.version}";
> +
> +  runScript = "${runescape-launcher-runtime}/bin/runescape-launcher";
> +

Gave it a go, adding it to the wrapper.nix file, which is what I assume you mean and it crashes and before it does it's got that strange font rendering issue:

![screenshot_20171117_170924](https://user-images.githubusercontent.com/4717341/32935159-90e3bc32-cbba-11e7-8b60-bd5536d5fc95.png)

Here is the output: https://gist.github.com/fec0b781d1b077af4940e475fa7868d3.
