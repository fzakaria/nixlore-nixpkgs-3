From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.rpclib: init at 5.9.0
Date: Sun, 08 Sep 2019 17:15:56 +0000
Message-ID: <68305.rc322019862@nixpkgs.nixlore.dev>
In-Reply-To: <68305.patch.21d7971eb210@nixpkgs.nixlore.dev>
References: <68305@nixpkgs.nixlore.dev> <68305.patch.21d7971eb210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68305#discussion_r322019862
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/rpclib/default.nix b/pkgs/development/ocaml-modules/rpclib/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "mirage";
> +    repo = "ocaml-rpc";
> +    rev = "v${version}";
> +    sha256 = "108cw68kqzqbdbspdbdw8xrj186hrp0qz9kzslbsn0ls945641sy";
> +  };
> +
> +  buildInputs = [ alcotest cmdliner rresult xmlm yojson ];

Some of these libraries should be propagated. At least `rresult` and `result`; probably also `xmlm`.
