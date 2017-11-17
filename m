From: "fusion809" <fusion809@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] runescape-launcher: init at 2.2.4, fixes #30582
Date: Fri, 17 Nov 2017 05:54:15 +0000
Message-ID: <31075.rc151608074@nixpkgs.nixlore.dev>
In-Reply-To: <31075.rc151531611@nixpkgs.nixlore.dev>
References: <31075@nixpkgs.nixlore.dev> <31075.rc151531611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31075#discussion_r151608074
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

What add it to the file or run it at the command-line? I ran this package in NixOS (17.09) itself and it ran fine. Although afterwards running:

```bash
sudo nix-channel --update && sudo nix-env --upgrade
```

gave the error:

```bash
downloading Nix expressions from ‘https://d3g5gsiof5omrk.cloudfront.net/nixos/17.09/nixos-17.09.2075.ac35504065/nixexprs.tar.xz’...
downloading ‘https://d3g5gsiof5omrk.cloudfront.net/nixos/17.09/nixos-17.09.2075.ac35504065/nixexprs.tar.xz’... [7599/9693 KiB, 1879.1 KiB/s]
unpacking channels...
error: syntax error, unexpected $end, at /nix/store/hjag2invv11g2fhqv1hyzlvx2j0f17z5-env-manifest.nix:1:1
cannot unpack the channels at /run/current-system/sw/bin/nix-channel line 172.
```
