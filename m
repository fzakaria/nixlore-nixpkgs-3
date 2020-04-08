From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] plymouth: attempt to make flicker-free
Date: Wed, 08 Apr 2020 15:54:54 +0000
Message-ID: <84158.rc405631967@nixpkgs.nixlore.dev>
In-Reply-To: <84158.patch.6502fffaddbc@nixpkgs.nixlore.dev>
References: <84158@nixpkgs.nixlore.dev> <84158.patch.6502fffaddbc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84158#discussion_r405631967
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/plymouth/default.nix b/pkgs/os-specific/linux/plymouth/default.nix
> @@ -1,61 +1,81 @@
> [...]
>      "--with-background-end-color-stop=0x000000"
> -    "--with-release-file=/etc/os-release"
> -    "--without-system-root-install"
> +
>      "--without-rhgb-compat-link"
> +    "--without-system-root-install"
> +
> +    "--enable-drm"

Could you split clean ups and functional changes into a separate commit? It is hard to review otherwise.
