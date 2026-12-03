From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rex-terminal, rex-server, rex-terminfo: init
Date: Thu, 03 Dec 2026 20:06:07 +0000
Message-ID: <597185.rc4790737302@nixpkgs.nixlore.dev>
In-Reply-To: <597185.patch.c2e8a5c1ecd7@nixpkgs.nixlore.dev>
References: <597185@nixpkgs.nixlore.dev> <597185.patch.c2e8a5c1ecd7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597185#discussion_r4790737302
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261203200607.rPNZa7o1_7DO4ONHyk7F_TDk1k9xbis1aLOOpFTfvVo@z>

> diff --git a/pkgs/by-name/re/rex-server/package.nix b/pkgs/by-name/re/rex-server/package.nix
> @@ -0,0 +1,154 @@
> [...]
> +  nativeBuildInputs = lib.optional isZip unzip ++ lib.optional isLinux patchelf;
> +  # Keep stdenv's generated attributes out of the flat archive's source root
> +  sourceRoot = ".";
> +  preUnpack = ''
> +    mkdir source
> +    cd source
> +  '';
> +

upstream's flake has a few checks we can port as `passthru.tests`
