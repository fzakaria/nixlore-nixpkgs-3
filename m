From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] superTuxKart: fix broken build
Date: Thu, 07 Mar 2019 12:14:10 +0000
Message-ID: <56995.rc263356239@nixpkgs.nixlore.dev>
In-Reply-To: <56995.patch.a59375340407@nixpkgs.nixlore.dev>
References: <56995@nixpkgs.nixlore.dev> <56995.patch.a59375340407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56995#discussion_r263356239
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/super-tux-kart/default.nix b/pkgs/games/super-tux-kart/default.nix
> @@ -34,6 +34,9 @@ in stdenv.mkDerivation rec {
>      curl fribidi bluez libjpeg libpng
>    ];
>  
> +  # https://github.com/supertuxkart/stk-code/issues/3557#issuecomment-440794379
> +  patches = [ ./fix-for-system-glew.patch ];

This patch is taken from https://github.com/supertuxkart/stk-code/commit/3a3953f38c3555e87f3608d0291dbfccf34e9775? Would you please use `fetchPatch`? then we do not need to store the patch file ourselves.
