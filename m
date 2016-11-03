From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add jackline and (updated) ocaml-dependencies
Date: Thu, 03 Nov 2016 11:59:03 +0000
Message-ID: <20090.rc86328021@nixpkgs.nixlore.dev>
In-Reply-To: <20090.patch.18788cbac7fa@nixpkgs.nixlore.dev>
References: <20090@nixpkgs.nixlore.dev> <20090.patch.18788cbac7fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20090#discussion_r86328021
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/uuseg/default.nix b/pkgs/development/ocaml-modules/uuseg/default.nix
> @@ -1,40 +1,39 @@
> [...]
> -assert versionAtLeast (getVersion ocaml) "4.01";
> +buildOcaml rec {
>  
> -stdenv.mkDerivation {
> +  minimumSupportedOcamlVersion = "4.01";
>  
> -  name = "ocaml-${pname}-${version}";
> +  name = "${pname}";

name = pname;
