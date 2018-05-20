From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] s-tar: init at 1.5.3
Date: Sun, 20 May 2018 15:55:04 +0000
Message-ID: <40771.rc189463050@nixpkgs.nixlore.dev>
In-Reply-To: <40771.patch.d09580c3c916@nixpkgs.nixlore.dev>
References: <40771@nixpkgs.nixlore.dev> <40771.patch.d09580c3c916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40771#discussion_r189463050
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/star/default.nix b/pkgs/tools/archivers/star/default.nix
> @@ -0,0 +1,34 @@
> +{ stdenv, fetchurl }:
> +
> +stdenv.mkDerivation rec {
> +  name = "star-${version}";
> +  version = "1.5.3";
> +  src = fetchurl {
> +    url = "https://sourceforge.net/projects/s-tar/files/${name}.tar.gz";

Should use `mirror://sourceforge`. Something like
```
url = "mirror://sourceforge/s-tar/${name}.tar.gz";
```
might work.

There also seems to be a tar.bz2 download file as well so can use that. Saves a few bytes :-)
