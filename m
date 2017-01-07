From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: add PageSpeed module (Linux only)
Date: Sat, 07 Jan 2017 12:03:22 +0000
Message-ID: <21708.rc95057178@nixpkgs.nixlore.dev>
In-Reply-To: <21708.rc95056514@nixpkgs.nixlore.dev>
References: <21708@nixpkgs.nixlore.dev> <21708.rc95056514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21708#discussion_r95057178
X-GitHub-Login: Mic92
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

The AUR people mean it is apache: https://aur.archlinux.org/packages/psol/
In this case there is most likely a LICENSE file in the source tarball.
