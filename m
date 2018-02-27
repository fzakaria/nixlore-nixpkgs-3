From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] [RFC] A large batch of cross-compilation fixes
Date: Tue, 27 Feb 2018 17:50:27 +0000
Message-ID: <30882.rc171009185@nixpkgs.nixlore.dev>
In-Reply-To: <30882.rc159664531@nixpkgs.nixlore.dev>
References: <30882@nixpkgs.nixlore.dev> <30882.rc159664531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30882#discussion_r171009185
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/fuse/common.nix b/pkgs/os-specific/linux/fuse/common.nix
> @@ -30,7 +30,7 @@ in stdenv.mkDerivation rec {
>  
>    nativeBuildInputs = if isFuse3
>      then [ meson ninja pkgconfig ]
> -    else [ autoconf automake libtool ];
> +    else [ autoconf automake gettext libtool ];
>    buildInputs = stdenv.lib.optional (!isFuse3) gettext;

Done.
