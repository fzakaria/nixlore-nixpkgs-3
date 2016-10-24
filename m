From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyload: init at stable
Date: Mon, 24 Oct 2016 19:02:21 +0000
Message-ID: <19833.rc84759681@nixpkgs.nixlore.dev>
In-Reply-To: <19833.patch.9431130f4bae@nixpkgs.nixlore.dev>
References: <19833@nixpkgs.nixlore.dev> <19833.patch.9431130f4bae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19833#discussion_r84759681
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -19260,11 +19260,16 @@ in modules // {
> [...]
> +    propagatedBuildInputs = with self; [ pkgs.curl pkgs.openssl.out ];
>  
>      # error: invalid command 'test'
>      doCheck = false;
>  
> +    #TODO no idea why this is needed
> +    postInstall = ''
> +      ln -s ${pkgs.openssl.out}/lib/libcrypto* $out/lib/

Without this patch libopenssl is not found at runtime? Could you show me the output of `ldd`, in case this package contains a shared library.
