From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rambox-pro: init at 1.1.2
Date: Wed, 01 May 2019 17:08:25 +0000
Message-ID: <60380.rc280139562@nixpkgs.nixlore.dev>
In-Reply-To: <60380.patch.822614b0ddc0@nixpkgs.nixlore.dev>
References: <60380@nixpkgs.nixlore.dev> <60380.patch.822614b0ddc0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60380#discussion_r280139562
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/rambox-pro/default.nix b/pkgs/applications/networking/instant-messengers/rambox-pro/default.nix
> @@ -0,0 +1,46 @@
> +{ autoPatchelfHook, electron, fetchurl, makeDesktopItem, makeWrapper, nodePackages, nss, stdenv, xdg_utils, xorg }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "rambox-pro-${version}";

That should be:
```suggestion
  pname = "rambox-pro";
```
Then nix will automatically define package name as being `rambox-pro-1.1.2` (ie `${pname}-${version}`)
