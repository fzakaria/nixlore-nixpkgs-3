From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages: add crowbar, enable crowbar tests
Date: Fri, 29 May 2020 06:26:27 +0000
Message-ID: <88475.rc432279552@nixpkgs.nixlore.dev>
In-Reply-To: <88475@nixpkgs.nixlore.dev>
References: <88475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88475#discussion_r432279552
X-GitHub-Login: vbgl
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

Would `crowbar` build on Aarch-64 if tests were disabled on that platform?
