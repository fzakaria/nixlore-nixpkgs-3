From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.hierarchy-builder: init at 0.9.0
Date: Thu, 02 Jul 2020 10:02:36 +0000
Message-ID: <82325.rc448891725@nixpkgs.nixlore.dev>
In-Reply-To: <82325.rc391042945@nixpkgs.nixlore.dev>
References: <82325@nixpkgs.nixlore.dev> <82325.rc391042945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82325#discussion_r448891725
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/hierarchy-builder/default.nix b/pkgs/development/coq-modules/hierarchy-builder/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "math-comp";
> +    repo = "hierarchy-builder";
> +    inherit (param) rev sha256;
> +  };
> +
> +  nativeBuildInputs = [ which ];
> +  buildInputs = [ coq coq.ocaml coq.ocamlPackages.elpi coq-elpi ];

Yeah, it would be nice to have part of the standard library dedicated to CoqIDE users! (just kidding).

> Do you have 1 source - 1 binary

What do you mean?
