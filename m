From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.zmq: init at 20180726
Date: Fri, 19 Oct 2018 16:06:47 +0000
Message-ID: <48585.rc226700440@nixpkgs.nixlore.dev>
In-Reply-To: <48585.patch.1855814edf52@nixpkgs.nixlore.dev>
References: <48585@nixpkgs.nixlore.dev> <48585.patch.1855814edf52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48585#discussion_r226700440
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/zmq/default.nix b/pkgs/development/ocaml-modules/zmq/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    sha256 = "1f5l4bw78y4drabhyvmpj3z8k30bill33ca7bzhr02m55yf6gqpf";
> +  };
> +
> +  patches = [
> +    ./ocaml-zmq-issue43.patch
> +  ];
> +
> +  buildInputs = [ ocaml findlib dune stdint czmq ];

`stdint` should be propagated.
