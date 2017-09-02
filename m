From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nghttp2 => 1.24.0 + --enable-app
Date: Sat, 02 Sep 2017 17:22:43 +0000
Message-ID: <28376.rc136699888@nixpkgs.nixlore.dev>
In-Reply-To: <28376.rc134358689@nixpkgs.nixlore.dev>
References: <28376@nixpkgs.nixlore.dev> <28376.rc134358689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28376#discussion_r136699888
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/nghttp2/default.nix b/pkgs/development/libraries/nghttp2/default.nix
> @@ -6,6 +6,7 @@
>  , enableAsioLib ? false, boost ? null
>  , enableGetAssets ? false, libxml2 ? null
>  , enableJemalloc ? false, jemalloc ? null
> +, enableApp ? false

Actually, this made $out basically empty, as libs are in $lib, so it's maybe a little "oversplit".  ($out isn't normally referenced)
