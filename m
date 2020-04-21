From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add openttd `nml` and `grfcodec` tools
Date: Tue, 21 Apr 2020 19:23:20 +0000
Message-ID: <85698.rc412428988@nixpkgs.nixlore.dev>
In-Reply-To: <85698.patch.277d1a156909@nixpkgs.nixlore.dev>
References: <85698@nixpkgs.nixlore.dev> <85698.patch.277d1a156909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85698#discussion_r412428988
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/openttd/grfcodec.nix b/pkgs/games/openttd/grfcodec.nix
> @@ -0,0 +1,31 @@
> [...]
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp -a grfcodec grfid grfstrip nforenum $out/bin/
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Low-level (dis)assembler and linter for OpenTTD GRF files";
> +    homepage    = http://openttd.org/;

use quotes for URLs (RFC45)
