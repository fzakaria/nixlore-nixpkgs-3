From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocaml-astring: init at 0.8.3
Date: Fri, 04 Nov 2016 18:55:58 +0000
Message-ID: <20168.rc86611550@nixpkgs.nixlore.dev>
In-Reply-To: <20168.patch.7d40e0552f63@nixpkgs.nixlore.dev>
References: <20168@nixpkgs.nixlore.dev> <20168.patch.7d40e0552f63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20168#discussion_r86611550
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/astring/default.nix b/pkgs/development/ocaml-modules/astring/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +  installPhase = ''
> +    opam-installer --script --prefix=$out astring.install | sh
> +    ln -s $out/lib/astring $out/lib/ocaml/${ocaml.version}/site-lib/
> +  '';
> +
> +  meta = {
> +    homepage = http://erratique.ch/software/ptime;

s/ptime/astring/
