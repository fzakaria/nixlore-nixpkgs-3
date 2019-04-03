From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rdesktop: enable darwin support without libgssglue and credssp
Date: Wed, 03 Apr 2019 15:51:39 +0000
Message-ID: <58941.rc271811636@nixpkgs.nixlore.dev>
In-Reply-To: <58941.patch.fcede9bbf099@nixpkgs.nixlore.dev>
References: <58941@nixpkgs.nixlore.dev> <58941.patch.fcede9bbf099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58941#discussion_r271811636
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/rdesktop/default.nix b/pkgs/applications/networking/remote/rdesktop/default.nix
> @@ -11,18 +11,18 @@ stdenv.mkDerivation (rec {
> [...]
> +  buildInputs = [openssl libX11] ++ (if stdenv.isDarwin then [] else [libgssglue]);
>  
>    configureFlags = [
>      "--with-ipv6"
>      "--with-openssl=${openssl.dev}"
>      "--disable-smartcard"
> -  ];
> +  ] ++ (if stdenv.isDarwin then ["--disable-credssp"] else []);

Can you make this an argument? Something like ```enableCredssp ? !stdenv.isDarwin```.
