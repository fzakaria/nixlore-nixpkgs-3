From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add jackline and (updated) ocaml-dependencies
Date: Thu, 03 Nov 2016 12:22:56 +0000
Message-ID: <20090.rc86331028@nixpkgs.nixlore.dev>
In-Reply-To: <20090.rc86324749@nixpkgs.nixlore.dev>
References: <20090@nixpkgs.nixlore.dev> <20090.rc86324749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20090#discussion_r86331028
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/cstruct/default.nix b/pkgs/development/ocaml-modules/cstruct/default.nix
> @@ -1,20 +1,29 @@
> [...]
> +                   (if ppx_tools != null then ["--enable-ppx"] else []);
> +
>    buildInputs = [ocaml findlib camlp4];
> -  propagatedBuildInputs = [ocplib-endian sexplib_p4 lwt async_p4];
> +  propagatedBuildInputs = [ocplib-endian sexplib_p4 lwt async_p4 ppx_tools];
> +
> +  doCheck = true;
> +  checkTarget = "test";

Yes.
