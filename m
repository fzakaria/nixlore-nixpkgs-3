From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xkbd: init at 0.8.18
Date: Sat, 25 Aug 2018 15:31:20 +0000
Message-ID: <45623.rc212801343@nixpkgs.nixlore.dev>
In-Reply-To: <45623.rc212800860@nixpkgs.nixlore.dev>
References: <45623@nixpkgs.nixlore.dev> <45623.rc212800860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45623#discussion_r212801343
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/xkbd/default.nix b/pkgs/applications/misc/xkbd/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    autoconf
> +    automake
> +    libtool
> +    pkgconfig
> +  ];
> +
> +  preConfigure = ''
> +    aclocal

Ah right, you can just set `nativeBuildInputs = [ autoreconfHook ];` and remove `preConfigure` and it will work (tested this myself).
