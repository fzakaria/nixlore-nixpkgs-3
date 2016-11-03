From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add jackline and (updated) ocaml-dependencies
Date: Thu, 03 Nov 2016 11:47:41 +0000
Message-ID: <20090.rc86326436@nixpkgs.nixlore.dev>
In-Reply-To: <20090.patch.9554143a9c7e@nixpkgs.nixlore.dev>
References: <20090@nixpkgs.nixlore.dev> <20090.patch.9554143a9c7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20090#discussion_r86326436
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/otr/default.nix b/pkgs/development/ocaml-modules/otr/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  '';
> +
> +  installPhase = ''
> +    opam-installer --prefix=$out --script | sh
> +    ln -s $out/lib/otr $out/lib/ocaml/${ocaml.version}/site-lib
> +  '';
> +
> +  doCheck = true;

needed?
