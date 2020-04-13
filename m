From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] plymouth: attempt to make flicker-free
Date: Mon, 13 Apr 2020 18:01:04 +0000
Message-ID: <84158.rc407622369@nixpkgs.nixlore.dev>
In-Reply-To: <84158.patch.6502fffaddbc@nixpkgs.nixlore.dev>
References: <84158@nixpkgs.nixlore.dev> <84158.patch.6502fffaddbc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84158#discussion_r407622369
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/plymouth/default.nix b/pkgs/os-specific/linux/plymouth/default.nix
> @@ -1,61 +1,94 @@
> [...]
>    buildInputs = [
> -    gtk3 udev systemd
> +    gtk3 udev systemd freetype
> +  ];
> +
> +  patches = [
> +    # https://build.opensuse.org/package/show/openSUSE%3AFactory/plymouth
> +    ./manpages.patch

Why is this patch needed? Reading https://www.gnu.org/software/automake/manual/html_node/Man-Pages.html, it sounds like it should work as is.
