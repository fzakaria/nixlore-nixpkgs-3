From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tlf: Init at 1.3.2
Date: Sun, 10 Feb 2019 13:01:07 +0000
Message-ID: <55511.rc255336603@nixpkgs.nixlore.dev>
In-Reply-To: <55511.patch.319c412b5533@nixpkgs.nixlore.dev>
References: <55511@nixpkgs.nixlore.dev> <55511.patch.319c412b5533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55511#discussion_r255336603
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/tlf/default.nix b/pkgs/applications/radio/tlf/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  configureFlags = [ "--enable-hamlib" "--enable-fldigi-xmlrpc" ];
> +
> +  installPhase = ''
> +    mkdir -p $out/lib
> +
> +    # Hack around lack of libtinfo in NixOS
> +    ln -s ${ncurses.out}/lib/libncursesw.so.6 $out/lib/libtinfo.so.5
> +

`make install` is the default. The link command could just go into `postInstall`?
