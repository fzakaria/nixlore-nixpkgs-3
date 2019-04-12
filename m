From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fped: init at unstable-2017-05-11
Date: Fri, 12 Apr 2019 22:30:14 +0000
Message-ID: <51285.rc275082186@nixpkgs.nixlore.dev>
In-Reply-To: <51285.rc238277548@nixpkgs.nixlore.dev>
References: <51285@nixpkgs.nixlore.dev> <51285.rc238277548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51285#discussion_r275082186
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/fped/default.nix b/pkgs/applications/science/electronics/fped/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  src = fetchgit {
> +    url = "git://projects.qi-hardware.com/fped.git";
> +    rev = "fa98e58157b6f68396d302c32421e882ac87f45b";
> +    sha256 = "0xv364a00zwxhd9kg1z9sch5y0cxnrhk546asspyb9bh58sdzfy7";
> +  };
> +
> +  LEX="flex";
> +  RGBDEF="${netpbm}/share/netpbm/misc/rgb.txt";

@expipiplus1 This is needed https://github.com/NixOS/nixpkgs/pull/51285#issuecomment-482683277.
Things still built because it was on a different linux distro and without sandboxing.

Corrected in https://github.com/NixOS/nixpkgs/pull/51285/commits/d571ec0df025dfcc17196065e08c157b3b284ee9
