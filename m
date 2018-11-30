From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libgpiod: init at 2018-10-07
Date: Fri, 30 Nov 2018 16:56:36 +0000
Message-ID: <51287.rc237929278@nixpkgs.nixlore.dev>
In-Reply-To: <51287.patch.b9090bead664@nixpkgs.nixlore.dev>
References: <51287@nixpkgs.nixlore.dev> <51287.patch.b9090bead664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51287#discussion_r237929278
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libgpiod/default.nix b/pkgs/development/libraries/libgpiod/default.nix
> @@ -0,0 +1,41 @@
> +{ stdenv, fetchgit, autoconf, autoconf-archive, automake, libtool, pkgconfig, kmod, enable-tools ? true }:
> +
> +stdenv.mkDerivation rec {
> +  name = "libgpiod-${version}";
> +  version = "2018-10-07";
> +
> +  src = fetchgit {
> +    url = "git://git.kernel.org/pub/scm/libs/libgpiod/libgpiod.git";

this one also works in ugly networks:

```suggestion
    url = "https://git.kernel.org/pub/scm/libs/libgpiod/libgpiod.git";
```
