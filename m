From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openshift: migrate to using buildGoPackage
Date: Thu, 20 Dec 2018 17:36:11 +0000
Message-ID: <52572.rc243357617@nixpkgs.nixlore.dev>
In-Reply-To: <52572.patch.e4bc05f46044@nixpkgs.nixlore.dev>
References: <52572@nixpkgs.nixlore.dev> <52572.patch.e4bc05f46044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52572#discussion_r243357617
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/openshift/default.nix b/pkgs/applications/networking/cluster/openshift/default.nix
> @@ -29,13 +29,15 @@ in stdenv.mkDerivation rec {
> [...]
>  
>    # go > 1.10
>    # [FATAL] [14:44:02+0000] Please install Go version go or use PERMISSIVE_GO=y to bypass this check.
> -  buildInputs = [ removeReferencesTo makeWrapper which go rsync go-bindata kerberos clang ];
> +  buildInputs = [ which rsync go-bindata kerberos clang ];
>  
> -  outputs = [ "out" ];
> +  outputs = [ "out" "bin" ];

`bin` should become before `out`, but this is already the default so you can skip it.
