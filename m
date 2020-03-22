From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: dracut: init at 049
Date: Sun, 22 Mar 2020 13:53:34 +0000
Message-ID: <77868.rc396096282@nixpkgs.nixlore.dev>
In-Reply-To: <77868.patch.d617657371f2@nixpkgs.nixlore.dev>
References: <77868@nixpkgs.nixlore.dev> <77868.patch.d617657371f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77868#discussion_r396096282
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/dracut/default.nix b/pkgs/os-specific/linux/dracut/default.nix
> @@ -0,0 +1,100 @@
> [...]
> +  postPatch = ''
> +    substituteInPlace dracut.sh \
> +      --replace 'dracutbasedir=/usr/lib/dracut' "dracutbasedir=$out/lib/dracut"
> +    substituteInPlace lsinitrd.sh \
> +      --replace 'dracutbasedir=/usr/lib/dracut' "dracutbasedir=$out/lib/dracut"
> +  '';
> +  postFixup = ''
> +    wrapProgram $out/bin/dracut --set PATH ${lib.makeBinPath [

> No idea if wrapProgram is intended to be used like that.

@ajs124 I think it's supposed to be OK, see https://nixos.org/nixpkgs/manual/#ssec-stdenv-functions .
