From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: imagemagick: unable to access configure file `configure.xml'
Date: Wed, 22 Mar 2023 07:48:29 +0000
Message-ID: <82749.c1479052721@nixpkgs.nixlore.dev>
In-Reply-To: <82749@nixpkgs.nixlore.dev>
References: <82749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82749#issuecomment-1479052721
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rather late to the party, but this seems to be due to the half-executed `dev` output split done in https://github.com/NixOS/nixpkgs/commit/73f1f5eb3969743fe459e7cc36cfb766c7f5318a. Setting the correct path in the ImageMagick binaries would create a circular dependency between `dev` and `out`.

A workaround for end users would be:
```sh
export MAGICK_CONFIGURE_PATH=$(echo $(nix-build '<nixpkgs>' -A imagemagick.dev --no-out-link)/lib/ImageMagick-*/config-*)
convert -list configure
```
