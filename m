From: "CohenCyril" <CohenCyril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.hierarchy-builder: init at 0.9.0
Date: Tue, 30 Jun 2020 15:45:23 +0000
Message-ID: <82325.rc447786499@nixpkgs.nixlore.dev>
In-Reply-To: <82325.rc391042945@nixpkgs.nixlore.dev>
References: <82325@nixpkgs.nixlore.dev> <82325.rc391042945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82325#discussion_r447786499
X-GitHub-Login: CohenCyril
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

@vbgl  @Zimmi48
> Should `coq` be propagated? No. It is likely to use a different version of Coq to build the package and to use it. In the first case, for instance, we don’t need CoqIDE, the manual etc.

I thought I'd understand this later, but I just had a discussion with @gares and I still don't...
How could a different version of coq be compatible with hierarchy builder since the compiled vo are likely to be compatible only with the coq version they were compiled with?

Plus it would be really nice that hierarchy builder is available through `nix-shell -p coqPackages_8_11.hierarchy-builder`
