From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwig-studio3: 3.1.2 -> 3.1.3
Date: Thu, 26 Mar 2020 05:46:53 +0000
Message-ID: <82635.rc398330228@nixpkgs.nixlore.dev>
In-Reply-To: <82635.patch.1b534db1f18a@nixpkgs.nixlore.dev>
References: <82635@nixpkgs.nixlore.dev> <82635.patch.1b534db1f18a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82635#discussion_r398330228
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/bitwig-studio/bitwig-studio3.nix b/pkgs/applications/audio/bitwig-studio/bitwig-studio3.nix
> @@ -1,17 +1,16 @@
> -{ fetchurl, bitwig-studio1, pulseaudio, xorg }:
> +{ stdenv, fetchurl, bitwig-studio2, xorg, ... }:
>  
> -bitwig-studio1.overrideAttrs (oldAttrs: rec {
> +bitwig-studio2.overrideAttrs (oldAttrs: rec {

Usually, when packaging multiple versions, we factor out into something like a `common.nix` and then have the specific versions pass in the src and version themselves, rather than chaining them on top of each other with overrides. Here, if we change something idiosyncratic to the base package, we'd rebuild them all.

Take a look at `boost` for an example.
