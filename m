From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.plv8: 2.3.11 -> 2.3.12
Date: Wed, 03 Jul 2019 04:14:41 +0000
Message-ID: <64227.rc299770378@nixpkgs.nixlore.dev>
In-Reply-To: <64227.rc299766741@nixpkgs.nixlore.dev>
References: <64227@nixpkgs.nixlore.dev> <64227.rc299766741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64227#discussion_r299770378
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/plv8.nix b/pkgs/servers/sql/postgresql/ext/plv8.nix
> @@ -11,26 +11,26 @@ stdenv.mkDerivation rec {
> [...]
>    preConfigure = ''
>      patchShebangs ./generate_upgrade.sh
>    '';
>  
> -  buildPhase = "make -f Makefile.shared all";
> -
>    installPhase = ''
>      mkdir -p $out/bin

yes, it's for buildEnv to behave correctly. See https://github.com/NixOS/nixpkgs/issues/22653
