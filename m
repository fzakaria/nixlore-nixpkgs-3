From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gnome3: add GNOME Flashback sessions option
Date: Fri, 11 Jan 2019 19:12:30 +0000
Message-ID: <53695.rc247224626@nixpkgs.nixlore.dev>
In-Reply-To: <53695.rc246583914@nixpkgs.nixlore.dev>
References: <53695@nixpkgs.nixlore.dev> <53695.rc246583914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53695#discussion_r247224626
X-GitHub-Login: jtojnar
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

Here is a (commit adding this flag](https://gitlab.gnome.org/GNOME/gnome-flashback/commit/39dbfd09d4a7e16d5ca41319a62f173b8c79ca79) and a [relevant bug](https://bugzilla.gnome.org/show_bug.cgi?id=731173).
