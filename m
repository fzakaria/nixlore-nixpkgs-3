From: "maurer" <maurer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Frontc: init at 3.4
Date: Sat, 17 Sep 2016 10:16:41 +0000
Message-ID: <18575.rc79281067@nixpkgs.nixlore.dev>
In-Reply-To: <18575.rc79279634@nixpkgs.nixlore.dev>
References: <18575@nixpkgs.nixlore.dev> <18575.rc79279634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18575#discussion_r79281067
X-GitHub-Login: maurer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/frontc/default.nix b/pkgs/development/ocaml-modules/frontc/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  };
> +
> +  makeFlags = "PREFIX=$(out) OCAML_SITE=$(OCAMLFIND_DESTDIR)";
> +
> +  postInstall  = ''
> +     cp ${meta_file} META
> +     ocamlfind install FrontC $OCAMLFIND_DESTDIR/frontc/* META
> +     rm -rf $OCAMLFIND_DESTDIR/frontc

If you remove this line, you'll end up with both a /frontc and a /FrontC directory. The few packages which depend on this (not in nixpkgs atm but exist in opam) refer to FrontC, not frontc.

The patch that was previously referenced as `opam_patch` was the patch opam used to accomplish a similar renaming by editing the makefile, but this ended up being easier.
