From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Altcoins: remove obsolete override, update some altcoins
Date: Mon, 11 Sep 2017 19:47:38 +0000
Message-ID: <29248.rc138172254@nixpkgs.nixlore.dev>
In-Reply-To: <29248.patch.31f349dbb453@nixpkgs.nixlore.dev>
References: <29248@nixpkgs.nixlore.dev> <29248.patch.31f349dbb453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29248#discussion_r138172254
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/altcoins/namecoin.nix b/pkgs/applications/altcoins/namecoin.nix
> @@ -1,20 +1,32 @@
> [...]
> -  '';
> +  configureFlags = [ "--with-boost-libdir=${boost.out}/lib" ]
> +                     ++ optionals withGui [ "--with-gui=qt4" ];
>  
> -  meta = namecoind.meta;
> +  meta = {
> +    description = "Decentralized open source information registration and transfer system based on the Bitcoin cryptocurrency";
> +    homepage = http://namecoin.info;

Now https://namecoin.org
