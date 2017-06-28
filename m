From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mergerfs: 2.16.1 -> 2.22.1
Date: Wed, 28 Jun 2017 23:18:01 +0000
Message-ID: <26929.rc124679938@nixpkgs.nixlore.dev>
In-Reply-To: <26929.patch.8461e31dc95f@nixpkgs.nixlore.dev>
References: <26929@nixpkgs.nixlore.dev> <26929.patch.8461e31dc95f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26929#discussion_r124679938
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/mergerfs/default.nix b/pkgs/tools/filesystems/mergerfs/default.nix
> @@ -1,18 +1,19 @@
> [...]
> -    sha256 = "12fqgk54fnnibqiq82p4g2k6qnw3iy6dd64csmlf73yi67za5iwf";
> +    sha256 = "1rw9jxzryn687ivfis44aaflqhk77arm71q8hzlrs8lnjk83fn20";
>      deepClone = true;
> +    leaveDotGit = true;
>    };
>  
> -  buildInputs = [ fuse pkgconfig which attr pandoc git ];
> +  buildInputs = [ fuse pkgconfig which attr pandoc git autoconf automake libiconv libtool gettext ];

```
nativeBuildInputs = [ autoreconfHook pkgconfig gettext libtool git gettext pandoc which ];
buildInputs = [ fuse attr libiconv ];
```
