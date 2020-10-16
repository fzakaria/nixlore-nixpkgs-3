From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Startx: Implement xserverArgs, improve logfile location
Date: Fri, 16 Oct 2020 23:00:43 +0000
Message-ID: <80272.rc506755614@nixpkgs.nixlore.dev>
In-Reply-To: <80272.rc502253639@nixpkgs.nixlore.dev>
References: <80272@nixpkgs.nixlore.dev> <80272.rc502253639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80272#discussion_r506755614
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/x11/xorg/overrides.nix b/pkgs/servers/x11/xorg/overrides.nix
> @@ -760,6 +760,9 @@ self: super:
>      prePatch = ''
>        sed -i 's|^defaultserverargs="|&-logfile \"$HOME/.xorg.log\"|p' startx.cpp
>      '';
> +    postFixup = ''
> +      substituteInPlace $out/bin/startx --replace $out/etc/X11/xinit/xserverrc /etc/X11/xinit/xserverrc
> +    '';

The default xserverrc is in the Nix store, this changes it to /etc/.

The following patches handle the logfile, not xserverrc. Technically I could've put this in a separate PR but since I was touching startx anyways, I thought I'd bundle them together.
