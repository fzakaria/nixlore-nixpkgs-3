From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] aarch64: ZHF for aarch64 (1/??)
Date: Mon, 10 Dec 2018 19:53:24 +0000
Message-ID: <51813.rc240356725@nixpkgs.nixlore.dev>
In-Reply-To: <51813.rc240147381@nixpkgs.nixlore.dev>
References: <51813@nixpkgs.nixlore.dev> <51813.rc240147381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51813#discussion_r240356725
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/beignet/default.nix b/pkgs/development/libraries/beignet/default.nix
> @@ -107,5 +107,7 @@ stdenv.mkDerivation rec {
>      license = licenses.lgpl21Plus;
>      maintainers = with maintainers; [ artuuge zimbatm ];
>      platforms = platforms.linux;
> +    # Requires libdrm_intel
> +    badPlatforms = [ "aarch64-linux" ];

See b0482248fefbf3b6cdd9c92053cfb49778a3a3a8, platforms used are, simplified, `platforms - badplatforms`. [Current implementation](https://github.com/NixOS/nixpkgs/blob/475d653afdbd8fe3e00ccfd22a30014b0df7aeaa/pkgs/stdenv/generic/check-meta.nix#L206-L209).

For beignet specifically, I would have preferred having a way to compose `linux × [i686, x86_64]`, but I don't think it's possible with how the platforms work currently.
