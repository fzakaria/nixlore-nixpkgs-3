From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libaom: create shared libraries, fix version reported in aom.pc
Date: Mon, 17 Dec 2018 21:52:02 +0000
Message-ID: <52443.rc242329634@nixpkgs.nixlore.dev>
In-Reply-To: <52443.patch.1720abc26338@nixpkgs.nixlore.dev>
References: <52443@nixpkgs.nixlore.dev> <52443.patch.1720abc26338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52443#discussion_r242329634
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libaom/default.nix b/pkgs/development/libraries/libaom/default.nix
> @@ -13,6 +13,32 @@ stdenv.mkDerivation rec {
> [...]
> +  #   the versions before a project change (open-sourcing?)
> +  #   and as a result is 34K which is way too big just to fix this!
> +  #   * A stable URL to fetch this from works, but...
> +  # * Upon inspection the resulting CHANGELOG is shorter
> +  #   than this comment, so while yes this is a bit gross
> +  #   adding these 4 lines here does the job without
> +  #   a huge patch in spirit of preferring upstream's fix
> +  #   instead of `sed -i 's/v0\.1\.0/v1.0.0/g' aom.pc` or so.

There build is pretty much over-engineered.
As simple ./create-relase 1.x that replaces a few strings would have also done the job.
