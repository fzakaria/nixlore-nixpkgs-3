From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME keyboard shortcuts settings incomplete
Date: Sun, 01 Jul 2018 20:04:42 +0000
Message-ID: <19590.c401629772@nixpkgs.nixlore.dev>
In-Reply-To: <19590@nixpkgs.nixlore.dev>
References: <19590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19590#issuecomment-401629772
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, for that you also need to add share/gsettings/mutter-3.28.0 or
something like that.

On Sun, 1 Jul 2018, 19:34 Moritz Kiefer, <notifications@github.com> wrote:

> It looks like the error I was seeing was related to fish shell not having
> XDG_DATA_DIRS setup properly and gnome-control-center keyboard was
> failing even if I didn’t attempt to change anything. I switched to bash and
> that particular problem disappeared, however I am now getting a different
> error message:
>
> > XDG_DATA_DIRS=$(nix-build -A gnome3.mutter '<nixpkgs>')/share:$XDG_DATA_DIRS gnome-control-center keyboard
>
> (gnome-control-center:1889): GLib-GIO-ERROR **: 19:26:41.468: Settings schema 'org.gnome.mutter.wayland.keybindings' is not installed
>
> Trace/breakpoint trap
>
> However, this schema seems to exist in mutter, so I sadly have no idea
> what is going on here:
>
> > cat $(nix-build -A gnome3.mutter '<nixpkgs>')/share/gnome-control-center/keybindings/50-mutter-wayland.xml
> <?xml version="1.0" encoding="UTF-8" ?>
> <KeyListEntries schema="org.gnome.mutter.wayland.keybindings"
>                 group="system"
>                 name="System"
>                 wm_name="Mutter"
>                 package="mutter">
>
> 	<KeyListEntry name="restore-shortcuts" description="Restore the keyboard shortcuts"/>
>
> </KeyListEntries>
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/19590#issuecomment-401621180>,
> or mute the thread
> <https://github.com/notifications/unsubscribe-auth/AArCYySg7N0Rs6WM64ihxmnVGhwflOGVks5uCQg4gaJpZM4KX6gg>
> .
>
