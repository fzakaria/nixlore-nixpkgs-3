From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Mons
Date: Sat, 01 Feb 2020 10:04:01 +0000
Message-ID: <79000.rc373771345@nixpkgs.nixlore.dev>
In-Reply-To: <79000.patch.506045e8c271@nixpkgs.nixlore.dev>
References: <79000@nixpkgs.nixlore.dev> <79000.patch.506045e8c271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79000#discussion_r373771345
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/mons/default.nix b/pkgs/tools/misc/mons/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +        owner = "Ventto";
> +        repo = pname;
> +        rev = "0c9e1a1dddff23a0525ed8e4ec9af8f9dd8cad4c";
> +        sha256 = "02c41mw3g1mgl91hhpz1n45iaqk9s7mdk1ixm8yv6sv17hy8rr4w";
> +        fetchSubmodules = true;
> +    };
> +
> +    preConfigure = ''sed -i 's/usr\///' Makefile'';

I recommend making a PR or issue upstream so that they use `$(DESTDIR)$(PREFIX)` in the makefile, where PREFIX defaults to `/usr`. And then add a link to it here.
