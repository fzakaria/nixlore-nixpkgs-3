From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] plymouth: attempt to make flicker-free
Date: Mon, 13 Apr 2020 19:34:18 +0000
Message-ID: <84158.rc407672885@nixpkgs.nixlore.dev>
In-Reply-To: <84158.rc407620105@nixpkgs.nixlore.dev>
References: <84158@nixpkgs.nixlore.dev> <84158.rc407620105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84158#discussion_r407672885
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/plymouth/default.nix b/pkgs/os-specific/linux/plymouth/default.nix
> @@ -1,61 +1,94 @@
> [...]
>    ];
>  
>    postPatch = ''
>      sed -i \
> -      -e "s#\$(\$PKG_CONFIG --variable=systemdsystemunitdir systemd)#$out/etc/systemd/system#g" \
> -      -e "s#plymouthplugindir=.*#plymouthplugindir=/etc/plymouth/plugins/#" \
>        -e "s#plymouththemedir=.*#plymouththemedir=/etc/plymouth/themes#" \
> +      -e "s#plymouthplugindir=.*#plymouthplugindir=/etc/plymouth/plugins/#" \

Reverted.
