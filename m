From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Investigate using upstream desktop session files
Date: Tue, 22 May 2018 20:11:19 +0000
Message-ID: <39871.c391124432@nixpkgs.nixlore.dev>
In-Reply-To: <39871@nixpkgs.nixlore.dev>
References: <39871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39871#issuecomment-391124432
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So there might be too much friction against upstream :frowning_face:

GDM (@halfline) is open to merging our `XDG_DATA_DIRS` patch, not sure about others.

> Also not sure how to deal with launching eg. dbus and pulseaudio?

Pulseaudio should be socket activated, dbus session is launched by `gnome-session`, I think.

> Another complication using upstream session files might be launching desktop environments with a custom window manager? Though that isn't a problem with wayland.

I think that will still require custom desktop files – for example, [flashback](https://github.com/NixOS/nixpkgs/pull/26528#issuecomment-386909933) uses `RequiredComponents` in the desktop file to launch the window manager (one file has metacity, the other compiz). Hopefully, it will be cleaner than the long script thanks to PAM and everything.

> Somewhat off topic, I'm guessing the most straightforward way of adding wayland support would be bypassing the existing xsession system since it's quite intricate and adds X specific things in a lot of places.

> So simply make a separate store path for wayland .desktop files (eg. `/nix/store/*wayland-sessions/wayland-sessions/`) populated using a separate `waylandSession` option. The `waylandSession` wouldn't need to be consolidated in a shared script like `xsession`, but could rather be desktop specific, possibly with some shared defaults that launches dbus etc. Does that seem like a reasonable way to go?

I still think the following procedure (i.e. skipping the `waylandSession`) is the way to go:

1. Change the xsession system to use `$out/share/xsessions` and modify NixOS display manager modules to use that path.
2. Apply the [`XDG_DATA_DIRS` patch](https://github.com/NixOS/nixpkgs/issues/34101#issuecomment-385848430) to GDM and change the GDM module to use `XDG_DATA_DIRS` instead of `GDM_SESSIONS_DIR`.
3. Incrementally port the xsession system to PAM
4. Try to make the wayland session work.
