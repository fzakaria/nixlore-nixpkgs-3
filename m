From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Startx: Implement xserverArgs, improve logfile location
Date: Fri, 09 Oct 2020 07:53:33 +0000
Message-ID: <80272.rc502251119@nixpkgs.nixlore.dev>
In-Reply-To: <80272.patch.c05f8c1a278e@nixpkgs.nixlore.dev>
References: <80272@nixpkgs.nixlore.dev> <80272.patch.c05f8c1a278e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80272#discussion_r502251119
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/x11/xorg/overrides.nix b/pkgs/servers/x11/xorg/overrides.nix
> @@ -759,9 +759,6 @@ self: super:
>      ];
>      propagatedBuildInputs = [ self.xauth ]
>                           ++ lib.optionals isDarwin [ self.libX11 self.xorgproto ];
> -    prePatch = ''
> -      sed -i 's|^defaultserverargs="|&-logfile \"$HOME/.xorg.log\"|p' startx.cpp
> -    '';

I think this should be part of the commit were you patched xorg.
