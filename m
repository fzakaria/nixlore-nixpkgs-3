From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add BAP to nixpkgs
Date: Mon, 03 Apr 2017 07:19:20 +0000
Message-ID: <24586.rc109352125@nixpkgs.nixlore.dev>
In-Reply-To: <24586.patch.7171d16fd40e@nixpkgs.nixlore.dev>
References: <24586@nixpkgs.nixlore.dev> <24586.patch.7171d16fd40e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24586#discussion_r109352125
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/bap/default.nix b/pkgs/development/ocaml-modules/bap/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +  export CAML_LD_LIBRARY_PATH=$CAML_LD_LIBRARY_PATH:$OCAMLFIND_DESTDIR/bap-plugin-llvm/:$OCAMLFIND_DESTDIR/bap/
> +  cat <<EOF > tools/baptop
> +  #!/bin/bash
> +  export OCAMLPATH=\$OCAMLPATH:`echo $OCAMLPATH`
> +  export PATH=\$PATH:`echo $PATH`
> +  export CAML_LD_LIBRARY_PATH=\$CAML_LD_LIBRARY_PATH:`echo $CAML_LD_LIBRARY_PATH`
> +  exec ${utop}/bin/utop -ppx ppx-bap -short-paths -require "bap.top" "\$@"
> +  EOF

`makeWrapper` would be a little more readable. There is also a `--add-flags` option. Also
``
`echo $PATH`
`` is unnecessary: just `$PATH` should be enough
