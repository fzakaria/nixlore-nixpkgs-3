From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chrootenv: strip the binary
Date: Sun, 04 Nov 2018 11:34:27 +0000
Message-ID: <49725.rc230585090@nixpkgs.nixlore.dev>
In-Reply-To: <49725.patch.cea0e9226f09@nixpkgs.nixlore.dev>
References: <49725@nixpkgs.nixlore.dev> <49725.patch.cea0e9226f09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49725#discussion_r230585090
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-fhs-userenv/chrootenv/default.nix b/pkgs/build-support/build-fhs-userenv/chrootenv/default.nix
> @@ -1,19 +1,15 @@
> [...]
> -    cc ${./chrootenv.c} $(pkg-config --cflags --libs glib-2.0) -o $out
> -    ${stdenv.cc.bintools.bintools}/bin/strip $out
> -  '';
> -
>    meta = with stdenv.lib; {
>      description = "Setup mount/user namespace for FHS emulation";
> -    license = licenses.free;
> +    license = licenses.mit;

That is, Nixpkgs license.
