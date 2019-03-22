From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bicon: init at unstable-2018-08-10
Date: Fri, 22 Mar 2019 19:00:25 +0000
Message-ID: <58128.rc268301693@nixpkgs.nixlore.dev>
In-Reply-To: <58128.patch.fd898f66949e@nixpkgs.nixlore.dev>
References: <58128@nixpkgs.nixlore.dev> <58128.patch.fd898f66949e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58128#discussion_r268301693
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/bicon/default.nix b/pkgs/applications/misc/bicon/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  preConfigure = ''
> +    patchShebangs ./autogen.sh
> +    patchShebangs ./configure
> +    patchShebangs ./font/bicon-bdf2psf.pl
> +  '';
> +
> +  configureFlags = [
> +    "--enable-fribidi --with-gtk=2.0,3.0"

`configureFlags` is [a list of strings passed as additional arguments](https://nixos.org/nixpkgs/manual/#ssec-configure-phase). It is probably desired to split those two flags into two discrete strings. (It ends up working due to an implementation detail.)
