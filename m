From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Startx: Implement xserverArgs, improve logfile location
Date: Mon, 17 Feb 2020 08:19:07 +0000
Message-ID: <80272.rc380035254@nixpkgs.nixlore.dev>
In-Reply-To: <80272.rc379930472@nixpkgs.nixlore.dev>
References: <80272@nixpkgs.nixlore.dev> <80272.rc379930472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80272#discussion_r380035254
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/x11/xorg/overrides.nix b/pkgs/servers/x11/xorg/overrides.nix
> @@ -748,8 +748,9 @@ self: super:
>      ];
>      propagatedBuildInputs = [ self.xauth ]
>                           ++ lib.optionals isDarwin [ self.libX11 self.xorgproto ];
> -    prePatch = ''
> -      sed -i 's|^defaultserverargs="|&-logfile \"$HOME/.xorg.log\"|p' startx.cpp
> +    # Link to system's xserverrc
> +    fixupPhase = ''
> +      ln -sf /etc/X11/xinit/xserverrc $out/etc/X11/xinit/xserverrc

Thanks!
