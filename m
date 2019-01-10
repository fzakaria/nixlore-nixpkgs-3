From: "chpatrick" <chpatrick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gnome3: add GNOME Flashback sessions option
Date: Thu, 10 Jan 2019 19:29:54 +0000
Message-ID: <53695.rc246891974@nixpkgs.nixlore.dev>
In-Reply-To: <53695.rc246583914@nixpkgs.nixlore.dev>
References: <53695@nixpkgs.nixlore.dev> <53695.rc246583914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53695#discussion_r246891974
X-GitHub-Login: chpatrick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/misc/gnome-flashback-session/default.nix b/pkgs/desktops/gnome-3/misc/gnome-flashback-session/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +    cat << 'EOF' > $out/libexec/gnome-flashback-${wmName}
> +    #!${bash}/bin/sh
> +
> +    if [ -z $XDG_CURRENT_DESKTOP ]; then
> +      export XDG_CURRENT_DESKTOP="GNOME-Flashback:GNOME"
> +    fi
> +
> +    exec ${gnome3.gnome-session}/bin/gnome-session --session=gnome-flashback-${wmName} "$@"

It works for me without it and it's not a documented `gnome-session` flag so I think we should add it if someone needs it.
