From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ccache: enable build on macOS
Date: Sat, 17 Sep 2016 20:20:40 +0000
Message-ID: <18135.rc79291277@nixpkgs.nixlore.dev>
In-Reply-To: <18135.patch.d3274e8ae3bd@nixpkgs.nixlore.dev>
References: <18135@nixpkgs.nixlore.dev> <18135.patch.d3274e8ae3bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18135#discussion_r79291277
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/ccache/default.nix b/pkgs/development/tools/misc/ccache/default.nix
> @@ -63,7 +66,7 @@ let ccache = stdenv.mkDerivation rec {
>      downloadPage = https://ccache.samba.org/download.html;
>      license = licenses.gpl3Plus;
>      maintainers = with maintainers; [ nckx ];
> -    platforms = with platforms; linux;
> +    platforms = stdenv.lib.platforms.unix;

platforms is already in scope here so you can just use `platforms.unix`
