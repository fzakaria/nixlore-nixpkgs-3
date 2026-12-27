From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pcscd: use /etc/reader.conf.d
Date: Sun, 27 Dec 2026 15:02:38 +0000
Message-ID: <607638.rc5066921797@nixpkgs.nixlore.dev>
In-Reply-To: <607638.rc5063563263@nixpkgs.nixlore.dev>
References: <607638@nixpkgs.nixlore.dev> <607638.rc5063563263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607638#discussion_r5066921797
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pc/pcsclite/package.nix b/pkgs/by-name/pc/pcsclite/package.nix
> @@ -45,7 +45,6 @@ stdenv.mkDerivation (finalAttrs: {
>    };
>  
>    mesonFlags = [
> -    (lib.mesonOption "sysconfdir" "/etc")

So path being wrong is indeed an upstream bug, `sysconfdir` defaults to `etc`, not `/etc`. I opened https://github.com/LudovicRousseau/PCSC/pull/275.
