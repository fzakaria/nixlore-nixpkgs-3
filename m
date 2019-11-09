From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] picat: 1.9 -> 2.7
Date: Sat, 09 Nov 2019 04:41:35 +0000
Message-ID: <73068.rc344428855@nixpkgs.nixlore.dev>
In-Reply-To: <73068.patch.4060d27b43ff@nixpkgs.nixlore.dev>
References: <73068@nixpkgs.nixlore.dev> <73068.patch.4060d27b43ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73068#discussion_r344428855
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/picat/default.nix b/pkgs/development/compilers/picat/default.nix
> @@ -1,27 +1,29 @@
> [...]
> -    make -f Makefile.picat.$ARCH
> +    make -f Makefile.$ARCH
>    '';
>  
>    installPhase = ''
>      mkdir -p $out/bin
> -    cp picat_$ARCH $out/bin/picat
> +    cp picat $out/bin/picat

can replace both lines with:
```suggestion
    install -D m755 picat -t $out/bin/picat
```
