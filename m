From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xosview2: init at 2.2.2
Date: Wed, 25 Oct 2017 09:11:05 +0000
Message-ID: <30629.rc146795817@nixpkgs.nixlore.dev>
In-Reply-To: <30629.patch.5bc4ef873717@nixpkgs.nixlore.dev>
References: <30629@nixpkgs.nixlore.dev> <30629.patch.5bc4ef873717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30629#discussion_r146795817
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/xosview2/default.nix b/pkgs/tools/X11/xosview2/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    name = "${name}.tar.gz";
> +  };
> +
> +  doCheck = false;
> +
> +  buildInputs = [ xorg.libX11 ];
> +
> +  meta = {

If you do ```meta = with stdenv.lib; { ``` instead you can get rid of all the ```stdenv.lib.``` stuff below.
