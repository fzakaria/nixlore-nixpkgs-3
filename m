From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages: add crowbar, enable crowbar tests
Date: Tue, 09 Jun 2020 15:47:40 +0000
Message-ID: <88475.rc437535377@nixpkgs.nixlore.dev>
In-Reply-To: <88475.rc432279552@nixpkgs.nixlore.dev>
References: <88475@nixpkgs.nixlore.dev> <88475.rc432279552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88475#discussion_r437535377
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/crowbar/default.nix b/pkgs/development/ocaml-modules/crowbar/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  minimumOCamlVersion = "4.08";
> +
> +  # disable xmldiff tests, so we don't need to package unmaintained and legacy pkgs
> +  postPatch = "rm -rf examples/xmldiff";
> +
> +  propagatedBuildInputs = [ ocplib-endian cmdliner afl-persistent ];
> +  checkInputs = [ calendar fpath pprint uutf uunf uucp ];
> +  doCheck = true;

Yes, it seems so. Disabled tests on Aarch64 and crowbar as well as index build fine on ofborg now (can't test it myself unfortunately).
