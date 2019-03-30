From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bicon: init at unstable-2018-08-10
Date: Sat, 30 Mar 2019 02:39:41 +0000
Message-ID: <58128.rc270610155@nixpkgs.nixlore.dev>
In-Reply-To: <58128.patch.fd898f66949e@nixpkgs.nixlore.dev>
References: <58128@nixpkgs.nixlore.dev> <58128.patch.fd898f66949e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58128#discussion_r270610155
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/bicon/default.nix b/pkgs/applications/misc/bicon/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    patchShebangs ./configure
> +    patchShebangs ./font/bicon-bdf2psf.pl
> +  '';
> +
> +  configureFlags = [
> +    "--enable-fribidi"
> +    "--with-gtk=2.0,3.0"
> +  ];

I can't see these options in the README https://github.com/behdad/bicon/blob/38725c062a83ab19c4e4b4bc20eb9535561aa76c/README
or configure.ac https://github.com/behdad/bicon/blob/38725c062a83ab19c4e4b4bc20eb9535561aa76c/configure.ac
If you look at the build log, it says:
```
configure: WARNING: unrecognized options: --enable-fribidi, --with-gtk
```
So, I guess, we don't need them.
