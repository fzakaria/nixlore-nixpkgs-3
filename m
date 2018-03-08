From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qmc2 : init at 0.195
Date: Thu, 08 Mar 2018 19:27:07 +0000
Message-ID: <35057.rc173264847@nixpkgs.nixlore.dev>
In-Reply-To: <35057.patch.a611114b463e@nixpkgs.nixlore.dev>
References: <35057@nixpkgs.nixlore.dev> <35057.patch.a611114b463e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35057#discussion_r173264847
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/qmc2/default.nix b/pkgs/misc/emulators/qmc2/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  name = "qmc2-${version}";
> +  version = "0.195";
> +
> +  src = fetchurl {
> +      url = "https://netix.dl.sourceforge.net/project/qmc2/qmc2/${version}/${name}.tar.gz";
> +      #url = "mirror://sourceforge/projects/qmc2/files/qmc2/${version}/${name}.tar.gz/download";

Please delete this comment, and instead of using this `netix...` url use the mirror we have, like this: https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/misc/mantisbt.nix#L13
