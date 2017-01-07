From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: add PageSpeed module (Linux only)
Date: Sat, 07 Jan 2017 10:50:39 +0000
Message-ID: <21708.rc95056514@nixpkgs.nixlore.dev>
In-Reply-To: <21708.patch.0d4d401b7f67@nixpkgs.nixlore.dev>
References: <21708@nixpkgs.nixlore.dev> <21708.patch.0d4d401b7f67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21708#discussion_r95056514
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/nginx/modules.nix b/pkgs/servers/http/nginx/modules.nix
> @@ -136,4 +136,37 @@
> [...]
> +      owner  = "pagespeed";
> +      repo   = "ngx_pagespeed";
> +      rev    = "v${version}-beta";
> +      sha256 = "03dvzf1lgsjxcs1jjxq95n2rhgq0wy0f9ahvgascy0fak7qx4xj9";
> +    };
> +
> +    psol = pkgs.fetchzip {
> +      url    = "https://dl.google.com/dl/page-speed/psol/${version}.tar.gz";

I can't seem to find any license for these binaries. Do you know more?

If we can't distribute these `license = pkgs.stdenv.lib.licenses.unfree` should added to the meta attribute.
