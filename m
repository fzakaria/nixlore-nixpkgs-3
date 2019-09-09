From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/xterm: Replace by nixos/xsession
Date: Mon, 09 Sep 2019 18:52:54 +0000
Message-ID: <68371.rc322400084@nixpkgs.nixlore.dev>
In-Reply-To: <68371.rc322393912@nixpkgs.nixlore.dev>
References: <68371@nixpkgs.nixlore.dev> <68371.rc322393912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68371#discussion_r322400084
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/xsession.nix b/nixos/modules/services/x11/desktop-managers/xsession.nix
> @@ -0,0 +1,33 @@
> [...]
> +  };
> +
> +  config = mkIf cfg.enable {
> +
> +    services.xserver.desktopManager.session = singleton
> +      { name = "xsession";
> +        start = ''
> +          ${pkgs.gnome3.zenity}/bin/zenity --error --text 'The user must provide a ~/.xsession file containing session startup commands.' --no-wrap

Looks like I was thinking about `xmessage` when I said `xdialog`. I do agree this require a change to not bring gnome3 into scope.
