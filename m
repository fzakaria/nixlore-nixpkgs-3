From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.ocaml-protoc: init at 1.2.0
Date: Tue, 17 Sep 2019 15:56:12 +0000
Message-ID: <68962.rc325251197@nixpkgs.nixlore.dev>
In-Reply-To: <68962.r289371061@nixpkgs.nixlore.dev>
References: <68962@nixpkgs.nixlore.dev> <68962.r289371061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68962#discussion_r325251197
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/protoc/default.nix b/pkgs/development/ocaml-modules/protoc/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    export PREFIX=`pwd`/tmp
> +    make all.install.build
> +    make check_install
> +    make lib.install
> +    make bin.install
> +  '';
> +
> +  buildInputs = [ ppx_deriving_protobuf ];

Should this be propagated?
