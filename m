From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pcscd: use /etc/reader.conf.d
Date: Sat, 26 Dec 2026 23:58:26 +0000
Message-ID: <607638.rc5063563263@nixpkgs.nixlore.dev>
In-Reply-To: <607638@nixpkgs.nixlore.dev>
References: <607638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607638#discussion_r5063563263
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261226235826.MpabUIQgDKunMoGZl3GkMFDGRUrO4EUlz9B9PcENZIk@z>

> diff --git a/pkgs/by-name/pc/pcsclite/package.nix b/pkgs/by-name/pc/pcsclite/package.nix
> @@ -45,7 +45,6 @@ stdenv.mkDerivation (finalAttrs: {
>    };
>  
>    mesonFlags = [
> -    (lib.mesonOption "sysconfdir" "/etc")

This seems to cause this: `EnvironmentFile= path is not absolute, ignoring: etc/default/pcscd`, but if we can figure out why it does that weirdly it's probably a good idea.

Tangentially, I think we can also drop the `usbdropdir` option below
