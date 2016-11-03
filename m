From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add jackline and (updated) ocaml-dependencies
Date: Thu, 03 Nov 2016 11:52:35 +0000
Message-ID: <20090.rc86327121@nixpkgs.nixlore.dev>
In-Reply-To: <20090.patch.0c8859fd17eb@nixpkgs.nixlore.dev>
References: <20090@nixpkgs.nixlore.dev> <20090.patch.0c8859fd17eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20090#discussion_r86327121
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ptime/default.nix b/pkgs/development/ocaml-modules/ptime/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  installPhase = ''
> +    opam-installer --script --prefix=$out ptime.install | sh
> +    ln -s $out/lib/ptime $out/lib/ocaml/${ocaml.version}/site-lib
> +  '';
> +
> +  meta = {
> +    homepage = http://erratique.ch/software/ptime;
> +    description = "POSIX time for OCaml";

.
