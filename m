From: "imnotpoz" <imnotpoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nightcap: init at 0.7.0
Date: Thu, 03 Dec 2026 18:40:45 +0000
Message-ID: <595036.rc4789629789@nixpkgs.nixlore.dev>
In-Reply-To: <595036.rc4789470816@nixpkgs.nixlore.dev>
References: <595036@nixpkgs.nixlore.dev> <595036.rc4789470816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595036#discussion_r4789629789
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261203184045.dQaOkG59F1uUcXYiwZDBTSvOE_gS0oPJELV2CYvEjm4@z>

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

just read the project author's comment above about vulkan needing to be pinned, it builds and runs for me without both `vulkan-loader` and `vulkan-headers` - not sure about the game itself, but I'm `buildInputs` and `nativeBuildInputs` I don't think should affect runtime?
