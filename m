From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tlf: Init at 1.3.2
Date: Sun, 10 Feb 2019 14:20:15 +0000
Message-ID: <55511.rc255339576@nixpkgs.nixlore.dev>
In-Reply-To: <55511.patch.319c412b5533@nixpkgs.nixlore.dev>
References: <55511@nixpkgs.nixlore.dev> <55511.patch.319c412b5533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55511#discussion_r255339576
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/tlf/default.nix b/pkgs/applications/radio/tlf/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    rev = "${pname}-${version}";
> +    sha256 = "0gniysjm8aq5anq0a0az31vd6h1vyg56bifc7rpf53lsh9hkzmgc";
> +  };
> +
> +  nativeBuildInputs = [ autoconf automake pkgconfig perl ];
> +  buildInputs = [ glib ncurses hamlib xmlrpc_c ];
> +
> +  preConfigure = "autoreconf --install";

That can be simplified by just placing `autoreconfHook` into `nativeBuildInputs`.
