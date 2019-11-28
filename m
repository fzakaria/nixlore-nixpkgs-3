From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.owl: init at 0.7.1
Date: Thu, 28 Nov 2019 06:58:46 +0000
Message-ID: <74274.rc351616175@nixpkgs.nixlore.dev>
In-Reply-To: <74274.patch.639a8ac1d865@nixpkgs.nixlore.dev>
References: <74274@nixpkgs.nixlore.dev> <74274.patch.639a8ac1d865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74274#discussion_r351616175
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/owl/default.nix b/pkgs/development/ocaml-modules/owl/default.nix
> @@ -0,0 +1,15 @@
> +{ stdenv, buildDunePackage, fetchFromGitHub, alcotest
> +, eigen, stdio, stdlib-shims, openblasCompat, owl-base
> +}:
> +
> +buildDunePackage rec {
> +  pname = "owl";
> +
> +  inherit (owl-base) version owner src meta minimumSupportedOcamlVersion;

```suggestion
  inherit (owl-base) version src meta;
```
