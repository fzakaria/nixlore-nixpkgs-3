From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] palemoon: use upstream recommended options
Date: Fri, 29 Dec 2017 03:51:43 +0000
Message-ID: <33107.rc159023090@nixpkgs.nixlore.dev>
In-Reply-To: <33107.patch.3efe021416f8@nixpkgs.nixlore.dev>
References: <33107@nixpkgs.nixlore.dev> <33107.patch.3efe021416f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33107#discussion_r159023090
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/palemoon/default.nix b/pkgs/applications/networking/browsers/palemoon/default.nix
> @@ -59,12 +59,18 @@ stdenv.mkDerivation rec {
> [...]
>      ac_add_options --enable-application=browser
>      ac_add_options --enable-official-branding
>      ac_add_options --enable-optimize="-O2"
> +    ac_add_options --enable-release
> +    ac_add_options --enable-devtools
>      ac_add_options --enable-jemalloc
>      ac_add_options --enable-shared-js
> +    ac_add_options --enable-strip

This might be redundant, we strip in `fixupPhase`.
