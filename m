From: "bcc32" <bcc32@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ocamlPackages.cohttp-async: init at 2.5.1
Date: Sun, 12 Jul 2020 03:15:52 +0000
Message-ID: <88886.rc453260838@nixpkgs.nixlore.dev>
In-Reply-To: <88886.rc452716978@nixpkgs.nixlore.dev>
References: <88886@nixpkgs.nixlore.dev> <88886.rc452716978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88886#discussion_r453260838
X-GitHub-Login: bcc32
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/cohttp/async.nix b/pkgs/development/ocaml-modules/cohttp/async.nix
> @@ -0,0 +1,16 @@
> [...]
> +else
> +
> +  buildDunePackage {
> +    pname = "cohttp-async";
> +    useDune2 = true;
> +    inherit (cohttp) version src meta;
> +
> +    buildInputs = [ uri ppx_sexp_conv ];

I modeled this off of `cohttp/lwt.nix`.  I'm not especially clear on the difference, so I didn't make any changes.
