From: "LinArcX" <LinArcX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bicon: init at unstable-2018-08-10
Date: Sun, 14 Apr 2019 17:38:50 +0000
Message-ID: <58128.rc275166796@nixpkgs.nixlore.dev>
In-Reply-To: <58128.rc275159867@nixpkgs.nixlore.dev>
References: <58128@nixpkgs.nixlore.dev> <58128.rc275159867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58128#discussion_r275166796
X-GitHub-Login: LinArcX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/bicon/default.nix b/pkgs/applications/misc/bicon/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  buildInputs = [ fribidi kbd xkbutils perl ];
> +  nativeBuildInputs = [ autoreconfHook pkg-config ];
> +
> +  preConfigure = ''
> +    patchShebangs ./autogen.sh
> +    patchShebangs ./configure
> +    patchShebangs ./font/bicon-bdf2psf.pl

Done.
