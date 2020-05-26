From: "Julow" <Julow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Declare several versions of OCamlformat
Date: Tue, 26 May 2020 22:15:53 +0000
Message-ID: <88799.rc430737669@nixpkgs.nixlore.dev>
In-Reply-To: <88799.rc430303001@nixpkgs.nixlore.dev>
References: <88799@nixpkgs.nixlore.dev> <88799.rc430303001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88799#discussion_r430737669
X-GitHub-Login: Julow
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

Thanks ! I changed to fetchzip.
The added complexity (recursive argument set, unclear `sha256` argument) should go away when 0.11.0 is removed.
