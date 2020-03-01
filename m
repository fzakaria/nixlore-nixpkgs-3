From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] connman: 1.37 -> 1.38
Date: Sun, 01 Mar 2020 20:58:11 +0000
Message-ID: <80812.rc386140146@nixpkgs.nixlore.dev>
In-Reply-To: <80812.patch.aa44c23c7ab3@nixpkgs.nixlore.dev>
References: <80812@nixpkgs.nixlore.dev> <80812.patch.aa44c23c7ab3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80812#discussion_r386140146
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/connman/default.nix b/pkgs/tools/networking/connman/default.nix
> @@ -1,59 +1,171 @@
> [...]
> +  ];
>  
> -  nativeBuildInputs = [ pkgconfig file gawk ];
> +  nativeBuildInputs = [
> +    pkgconfig
> +    file
> +  ]
> +    ++ stdenv.lib.optionals (enableOpenvpn) [ openvpn ]

Add a global
```
let inherit (stdenv.lib) optionals; 
```
binding and just write `optionals`.
