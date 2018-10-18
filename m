From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] coq: add ocamlPackages in passthru
Date: Thu, 18 Oct 2018 16:14:01 +0000
Message-ID: <48617.rc226371824@nixpkgs.nixlore.dev>
In-Reply-To: <48617.patch.fa1247675544@nixpkgs.nixlore.dev>
References: <48617@nixpkgs.nixlore.dev> <48617.patch.fa1247675544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48617#discussion_r226371824
X-GitHub-Login: vbgl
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

Please do the corresponding cleaning in the various coq packages. Thanks.
