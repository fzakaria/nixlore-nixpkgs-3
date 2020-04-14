From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ocamlPackages: jackline: switch to mirage-crypto and update dependencies
Date: Tue, 14 Apr 2020 10:16:32 +0000
Message-ID: <85142.rc408025417@nixpkgs.nixlore.dev>
In-Reply-To: <85142.rc408022725@nixpkgs.nixlore.dev>
References: <85142@nixpkgs.nixlore.dev> <85142.rc408022725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85142#discussion_r408025417
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/mirage-flow/unix.nix b/pkgs/development/ocaml-modules/mirage-flow/unix.nix
> @@ -0,0 +1,17 @@
> [...]
> +
> +  propagatedBuildInputs = [ fmt logs mirage-flow ocaml_lwt cstruct ];
> +
> +  doCheck = true;
> +  checkInputs = [ alcotest mirage-flow-combinators ];
> +
> +  meta = mirage-flow.meta // {
> +    description = "Flow implementations and combinators for MirageOS specialized to lwt";

Yeah, that's a copy-paste mistake, fixed.
