From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] navidrome-unwrapped: install completions
Date: Wed, 30 Dec 2026 20:05:42 +0000
Message-ID: <609219.rc5102521673@nixpkgs.nixlore.dev>
In-Reply-To: <609219.patch.f16bb8299f06@nixpkgs.nixlore.dev>
References: <609219@nixpkgs.nixlore.dev> <609219.patch.f16bb8299f06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609219#discussion_r5102521673
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230200542.491l8bhSVr_r8QgbqzvnpXHMoSizG7N4AS7BziCW5Oo@z>

> diff --git a/pkgs/by-name/na/navidrome-unwrapped/package.nix b/pkgs/by-name/na/navidrome-unwrapped/package.nix
> @@ -86,6 +88,14 @@ buildGo127Module (finalAttrs: {
>      "sqlite_fts5"
>    ];
>  
> +  preFixup = ''

Currently as implemented this will fail in cross-compilation. Could you either gate this behind `stdenv.buildPlatform.canExecute stdenv.hostPlatform` or behind emulator availability & usage?
