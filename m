From: "imnotpoz" <imnotpoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nightcap: init at 0.6.0
Date: Thu, 03 Dec 2026 18:27:47 +0000
Message-ID: <595036.rc4789470816@nixpkgs.nixlore.dev>
In-Reply-To: <595036.patch.8ed006ee702e@nixpkgs.nixlore.dev>
References: <595036@nixpkgs.nixlore.dev> <595036.patch.8ed006ee702e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595036#discussion_r4789470816
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261203182747.R-3Oi6M3ai_ELgeoIpJc9uvf2c-11tXn68_WZZqjfVc@z>

> diff --git a/pkgs/by-name/ni/nightcap/package.nix b/pkgs/by-name/ni/nightcap/package.nix
> @@ -0,0 +1,129 @@
> [...]
> +    minizip
> +    nlohmann_json
> +    openssl
> +    sdl3
> +    sdl3-ttf
> +    vulkan-loader
> +    webkitgtk_6_0
> +    zlib

there are several vendored libraries in `$out/lib/mocktail` that exist in nixpkgs (that and `libc.so`, `libdl.so`, `libm.so`), are they some specific pinned / patched version? if not, please devendor them
