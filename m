From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Frontc: init at 3.4
Date: Tue, 20 Sep 2016 20:58:14 +0000
Message-ID: <18575.rc79710781@nixpkgs.nixlore.dev>
In-Reply-To: <18575.rc79279634@nixpkgs.nixlore.dev>
References: <18575@nixpkgs.nixlore.dev> <18575.rc79279634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18575#discussion_r79710781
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

that looks better:

```
darwin> ls -l /nix/store/qpdm4z5kgk4rj375cl765nympc0a0689-ocaml-FrontC-3.4/lib/ocaml/4.01.0/site-lib
total 17
dr-xr-xr-x  13 lnl  staff  13 Jan  1  1970 FrontC

nixos> ls -l /nix/store/q7v8nxhhcd8g0wgyjcfwjb7l56xaxq34-ocaml-FrontC-3.4/lib/ocaml/4.01.0/site-lib                                                                                                                ~/.nix-defexpr/nixpkgs
total 9
dr-xr-xr-x 2 root root 13 Jan  1  1970 FrontC
```
