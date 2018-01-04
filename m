From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] [RFC] A large batch of cross-compilation fixes
Date: Thu, 04 Jan 2018 14:30:21 +0000
Message-ID: <30882.rc159664531@nixpkgs.nixlore.dev>
In-Reply-To: <30882@nixpkgs.nixlore.dev>
References: <30882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30882#discussion_r159664531
X-GitHub-Login: dezgeg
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

Sounds like you can drop the `buildInputs` line?
