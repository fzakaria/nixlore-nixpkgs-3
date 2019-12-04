From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ocamlPackages_latest.phylogenetics: init at unstable-2019-11-15
Date: Wed, 04 Dec 2019 17:52:38 +0000
Message-ID: <74837.rc353892857@nixpkgs.nixlore.dev>
In-Reply-To: <74837.patch.3fa5a19cf867@nixpkgs.nixlore.dev>
References: <74837@nixpkgs.nixlore.dev> <74837.patch.3fa5a19cf867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74837#discussion_r353892857
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/phylogenetics/default.nix b/pkgs/development/ocaml-modules/phylogenetics/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    rev    = "91c03834db065cf4a86f33affbb9cfd216defc9f";
> +    sha256 = "0i9m0633a6a724as35ix8z3p1gj267cl0hmqrpw4qfq39zxmgnxb";
> +  };
> +
> +  minimumOCamlVersion = "4.08";  # e.g., uses Float.min
> +
> +  checkInputs = [ alcotest ];
> +  buildInputs = [ ppx_deriving ];

This should be propagated, it seems.
