From: "proteansec" <proteansec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gopenvpn: init at 0.8
Date: Sat, 03 Dec 2016 09:40:40 +0000
Message-ID: <20859.rc90754184@nixpkgs.nixlore.dev>
In-Reply-To: <20859.rc90752689@nixpkgs.nixlore.dev>
References: <20859@nixpkgs.nixlore.dev> <20859.rc90752689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20859#discussion_r90754184
X-GitHub-Login: proteansec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-2/desktop/gopenvpn/default.nix b/pkgs/desktops/gnome-2/desktop/gopenvpn/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +  preBuild = ''
> +    # add no warnings flag to the Makefile, otherwise the following error will occur during built time:
> +    #
> +    #  > gopenvpn.c:978:10: error: format not a string literal and no format arguments [-Werror=format-security]
> +    #
> +    # Note that this wasn't solved by adding the "-Wformat-nonliteral -Wno-format-security -Wno-error=format-security"
> +    # flags
> +    sed -i -e '/^CFLAGS =/ s/$/ -w/' src/Makefile

Fixed, thank you for letting me know about this flag.
