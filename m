From: "maurer" <maurer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Frontc: init at 3.4
Date: Tue, 20 Sep 2016 16:36:28 +0000
Message-ID: <18575.rc79655265@nixpkgs.nixlore.dev>
In-Reply-To: <18575.rc79279634@nixpkgs.nixlore.dev>
References: <18575@nixpkgs.nixlore.dev> <18575.rc79279634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18575#discussion_r79655265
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

Hm, this sounds like a case sensitivity issue. I'll see if I can get the opam approach to work instead (where they patch the install script).

(Basically, OPAM, and packages depending on this, refer to FrontC, but it installs itself as frontc by default. IIRC HFS+ is case insensitive by default, so on OSX, my hack to move everything to FrontC does not work correctly).
