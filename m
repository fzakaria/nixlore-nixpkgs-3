From: "3noch" <3noch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: add PageSpeed module (Linux only)
Date: Mon, 09 Jan 2017 15:39:26 +0000
Message-ID: <21708.rc95178931@nixpkgs.nixlore.dev>
In-Reply-To: <21708.rc95056514@nixpkgs.nixlore.dev>
References: <21708@nixpkgs.nixlore.dev> <21708.rc95056514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21708#discussion_r95178931
X-GitHub-Login: 3noch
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

Is there a better place to put this PSOL library? It really could be used by any package, not just the pagespeed module.
