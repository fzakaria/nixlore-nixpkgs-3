From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] magic-wormhole: include manpage
Date: Wed, 17 Jul 2019 14:43:36 +0000
Message-ID: <64978.rc304444317@nixpkgs.nixlore.dev>
In-Reply-To: <64978.rc304288018@nixpkgs.nixlore.dev>
References: <64978@nixpkgs.nixlore.dev> <64978.rc304288018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64978#discussion_r304444317
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/magic-wormhole/default.nix b/pkgs/development/python-modules/magic-wormhole/default.nix
> @@ -37,6 +37,10 @@ buildPythonPackage rec {
>      sed -i -e "s|'ifconfig'|'${nettools}/bin/ifconfig'|" src/wormhole/ipaddrs.py
>    '';
>  
> +  postInstall = ''
> +    install -Dm644 docs/wormhole.1 $out/share/man/man1/wormhole.1

I think the executable is
```
❯ tree result/bin
result/bin
└── wormhole

0 directories, 1 file
```

so it's fine.
