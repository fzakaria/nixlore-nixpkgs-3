From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.rpclib: init at 5.9.0
Date: Mon, 09 Sep 2019 13:20:43 +0000
Message-ID: <68305.rc322237630@nixpkgs.nixlore.dev>
In-Reply-To: <68305.rc322019862@nixpkgs.nixlore.dev>
References: <68305@nixpkgs.nixlore.dev> <68305.rc322019862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68305#discussion_r322237630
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

Can you use package A without depending on package B? If the answer is “no”, then package A should propagate package B.

Regarding OCaml, the META files usually give precise information about link-time dependencies (look for “requires” lines in these files).
