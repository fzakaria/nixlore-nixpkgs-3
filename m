From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strongswan: Make it build on macOS
Date: Wed, 06 Mar 2019 17:31:40 +0000
Message-ID: <56969.rc263051729@nixpkgs.nixlore.dev>
In-Reply-To: <56969.patch.1609f860f58b@nixpkgs.nixlore.dev>
References: <56969@nixpkgs.nixlore.dev> <56969.patch.1609f860f58b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56969#discussion_r263051729
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/strongswan/default.nix b/pkgs/tools/networking/strongswan/default.nix
> @@ -89,15 +99,27 @@ stdenv.mkDerivation rec {
> [...]
>  
>    postInstall = ''
>      # this is needed for l2tp
>      echo "include /etc/ipsec.secrets" >> $out/etc/ipsec.secrets
>    '';
>  
> -  NIX_LDFLAGS = "-lgcc_s" ;
> +  NIX_LDFLAGS = optionalString (!stdenv.isDarwin) "-lgcc_s" ;

How about ```stdenv.cc.isGNU``` here?
