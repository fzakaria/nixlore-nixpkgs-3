From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] plymouth: attempt to make flicker-free
Date: Wed, 08 Apr 2020 07:07:57 +0000
Message-ID: <84158.rc405302924@nixpkgs.nixlore.dev>
In-Reply-To: <84158.patch.6502fffaddbc@nixpkgs.nixlore.dev>
References: <84158@nixpkgs.nixlore.dev> <84158.patch.6502fffaddbc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84158#discussion_r405302924
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/plymouth/default.nix b/pkgs/os-specific/linux/plymouth/default.nix
> @@ -1,61 +1,81 @@
> [...]
> -    autoreconfHook pkgconfig libxslt docbook_xsl
> +    pkgconfig autoreconfHook
> +    libxslt docbook_xsl
>    ];
>  
>    buildInputs = [
> -    gtk3 udev systemd
> +    gtk3 udev systemd freetype intltool

`intltool` should likely go to `nativeBuildInputs`.
