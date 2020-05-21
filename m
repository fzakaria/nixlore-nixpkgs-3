From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Swapspace: dynamically manage swapspace on NixOS
Date: Thu, 21 May 2020 16:43:04 +0000
Message-ID: <88093.rc428775979@nixpkgs.nixlore.dev>
In-Reply-To: <88093.patch.b95508166ba8@nixpkgs.nixlore.dev>
References: <88093@nixpkgs.nixlore.dev> <88093.patch.b95508166ba8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88093#discussion_r428775979
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/swapspace/default.nix b/pkgs/os-specific/linux/swapspace/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  buildInputs = [ autoconf automake ];
> +
> +  preConfigure = ''
> +    autoreconf -i
> +  '';
> +
> +  makeFlags = [ "PREFIX=$(out)" ];

might be the setup hook already provides some sane defaults here.

Also, while at it, any way to convince the build system to put the `swapspace` into `$out/bin`, not `$out/sbin`?
