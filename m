From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Frontc: init at 3.4
Date: Sat, 17 Sep 2016 18:52:21 +0000
Message-ID: <18575.rc79289804@nixpkgs.nixlore.dev>
In-Reply-To: <18575.rc79279634@nixpkgs.nixlore.dev>
References: <18575@nixpkgs.nixlore.dev> <18575.rc79279634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18575#discussion_r79289804
X-GitHub-Login: LnL7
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

I'm not sure if it's darwin specific or filesystem related, but my darwin machine only has `frontc` in the output before the postInstall hook. This means that you end up with an empty `lib/ocaml/4.01.0/site-lib`
