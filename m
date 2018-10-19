From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] coq: add ocamlPackages in passthru
Date: Fri, 19 Oct 2018 08:30:20 +0000
Message-ID: <48617.rc226569876@nixpkgs.nixlore.dev>
In-Reply-To: <48617.rc226371824@nixpkgs.nixlore.dev>
References: <48617@nixpkgs.nixlore.dev> <48617.rc226371824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48617#discussion_r226569876
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/coq/default.nix b/pkgs/applications/science/logic/coq/default.nix
> @@ -37,6 +37,8 @@ self = stdenv.mkDerivation {
>  
>    passthru = {
>      inherit coq-version;
> +    inherit ocamlPackages;
> +    # For compatibility
>      inherit (ocamlPackages) ocaml camlp5 findlib num;

Good point. Done.
