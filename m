From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dosfstools: fix build on darwin
Date: Fri, 12 May 2017 17:19:52 +0000
Message-ID: <25740.rc116281277@nixpkgs.nixlore.dev>
In-Reply-To: <25740.patch.867e7f4dcfc4@nixpkgs.nixlore.dev>
References: <25740@nixpkgs.nixlore.dev> <25740.patch.867e7f4dcfc4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25740#discussion_r116281277
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/dosfstools/default.nix b/pkgs/tools/filesystems/dosfstools/default.nix
> @@ -11,14 +11,14 @@ stdenv.mkDerivation rec {
>      sha256 = "1a2zn1655d5f1m6jp9vpn3bp8yfxhcmxx3mx23ai9hmxiydiykr1";
>    };
>  
> -  nativeBuildInputs = [ autoreconfHook pkgconfig ];
> +  nativeBuildInputs = [ autoreconfHook pkgconfig libiconv ];

this should be conditional for darwin, eg.

```nix
{
    nativeBuildInputs = [ autoreconfHook pkgconfig ]
      ++ stdenv.lib.optional stdenv.isDarwin libiconv;
}
```
