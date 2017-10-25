From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xosview2: init at 2.2.2
Date: Wed, 25 Oct 2017 09:10:00 +0000
Message-ID: <30629.rc146795564@nixpkgs.nixlore.dev>
In-Reply-To: <30629.patch.5bc4ef873717@nixpkgs.nixlore.dev>
References: <30629@nixpkgs.nixlore.dev> <30629.patch.5bc4ef873717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30629#discussion_r146795564
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/xosview2/default.nix b/pkgs/tools/X11/xosview2/default.nix
> @@ -0,0 +1,41 @@
> +{ stdenv, fetchurl, xorg }:
> +
> +stdenv.mkDerivation rec {
> +  name = "xosview2-${version}";
> +  version = "2.2.2";
> +
> +  src = fetchurl {
> +    url = "https://sourceforge.net/projects/xosview/files/${name}.tar.gz/download";

Please use the "mirror" syntax instead:

```
url = "mirror://sourceforge/xosview/${name}.tar.gz";
```
