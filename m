From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Startx: Implement xserverArgs, improve logfile location
Date: Fri, 16 Oct 2020 23:00:22 +0000
Message-ID: <80272.rc506755537@nixpkgs.nixlore.dev>
In-Reply-To: <80272.rc502251119@nixpkgs.nixlore.dev>
References: <80272@nixpkgs.nixlore.dev> <80272.rc502251119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80272#discussion_r506755537
X-GitHub-Login: Atemu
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

It's one logical step: Old solution with hard-coded path in xinit -> new solution with upstream path and configurable override in NixOS that was set up in the previous commits.
