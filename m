From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hebcal: init at 4.13
Date: Fri, 14 Jul 2017 05:54:57 +0000
Message-ID: <27373.rc127389230@nixpkgs.nixlore.dev>
In-Reply-To: <27373.patch.7d8bd8b53504@nixpkgs.nixlore.dev>
References: <27373@nixpkgs.nixlore.dev> <27373.patch.7d8bd8b53504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27373#discussion_r127389230
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/hebcal/default.nix b/pkgs/tools/misc/hebcal/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    repo = "hebcal";
> +    rev = "v${version}";
> +    sha256 = "0h9hbfkbq620sw9gnnkivv7yi7dnp1k6axzwr0yccbv5cg67xs3h";
> +  };
> +
> +  nativeBuildInputs = [ autoconf automake ];
> +
> +  preConfigure = "aclocal && autoconf && automake --foreign --add-missing";

I replaced that by `autoreconfHook`.
