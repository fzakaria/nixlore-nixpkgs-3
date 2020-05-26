From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Declare several versions of OCamlformat
Date: Tue, 26 May 2020 10:27:45 +0000
Message-ID: <88799.rc430312079@nixpkgs.nixlore.dev>
In-Reply-To: <88799.rc430303001@nixpkgs.nixlore.dev>
References: <88799@nixpkgs.nixlore.dev> <88799.rc430303001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88799#discussion_r430312079
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ocaml/ocamlformat/default.nix b/pkgs/development/tools/ocaml/ocamlformat/default.nix
> @@ -25,11 +56,49 @@ with ocamlPackages; buildDunePackage rec {
> [...]
>      menhir
>    ];
> +in
> +
> +rec {
> +  ocamlformat_0_11_0 = mkOCamlformat {
> +    version = "0.11.0";
> +    url = "https://github.com/ocaml-ppx/ocamlformat/archive/0.11.0.tar.gz";

Are `fetchzip` et al. more robust because the hash is checked after unpacking?
