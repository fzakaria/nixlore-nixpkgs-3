From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Skaware summer 2018 release
Date: Tue, 04 Sep 2018 11:11:32 +0000
Message-ID: <45970.rc214875146@nixpkgs.nixlore.dev>
In-Reply-To: <45970.rc214616731@nixpkgs.nixlore.dev>
References: <45970@nixpkgs.nixlore.dev> <45970.rc214616731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45970#discussion_r214875146
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/s6-linux-utils/default.nix b/pkgs/os-specific/linux/s6-linux-utils/default.nix
> @@ -28,16 +23,10 @@ in stdenv.mkDerivation rec {
>    ];
>  
>    postInstall = ''
> -    mkdir -p $doc/share/doc/s6-networking/
> -    mv doc $doc/share/doc/s6-networking/html
> -  '';
> +    # remove all s6 executables from build directory
> +    rm $(find -name "s6-*" -type f -mindepth 1 -maxdepth 1 -executable)

I am not so sure if many people are reading documentation from the nix store except for man/info pages though, which might be the reason, why it not installed by the build system in the first place. I know that debian has a policy that every command must have a man page.
