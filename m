From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Phosh - Mobile-friendly replacement for the GNOME shell
Date: Sun, 03 May 2020 15:59:00 +0000
Message-ID: <72715.c623131521@nixpkgs.nixlore.dev>
In-Reply-To: <72715@nixpkgs.nixlore.dev>
References: <72715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72715#issuecomment-623131521
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@masipcat

> If I remove these lines I get this error (and I'm not sure how to fix it...):
>
> ```
> [...]
> CMake Error: The source directory "/build/source" does not appear to contain CMakeLists.txt.
> Specify --help for usage, or press the help button on the CMake GUI.
> ```
>

You should drop `cmake` as it likely is not necessary, otherwise you need to set `dontUseCmakeConfigure = true;` to prevent `cmake` from taking over.

> In the meantime, I configured `passthru.providedSessions` in the phosh package and done some hacks so I can set `phosh` as the defaultSession for the lightdm, but after log in, the screen goes black (just the mouse cursor). Looking at `journalctl` I see:
>
> ```
> [...]
> May 03 16:12:38 nixos systemd[1]: NetworkManager-dispatcher.service: Succeeded.
> May 03 16:12:38 nixos xsession[908]: /nix/store/xlywn24f3hs3f7izn4mblmzdbbipybax-xrdb-1.2.0/bin/xrdb: Can't open display ''
> May 03 16:12:39 nixos systemd[898]: Reached target Current graphical user session.
> May 03 16:12:39 nixos .gnome-session-[925]: Could not make bus activated clients aware of XDG_CURRENT_DESKTOP=GNOME environment variable: Could not connect: Connection refused
> May 03 16:12:39 nixos xsession[908]: pci id for fd 9: 1234:1111, driver (null)
> May 03 16:12:40 nixos .gnome-session-[947]: Could not make bus activated clients aware of XDG_CURRENT_DESKTOP=GNOME environment variable: Could not connect: Connection refused
> May 03 16:12:40 nixos gnome-session[947]: gnome-session-binary[947]: WARNING: Could not make bus activated clients aware of XDG_MENU_PREFIX=gnome- environment variable: Could not connect: Connection refused
> May 03 16:12:40 nixos gnome-session-binary[947]: WARNING: Could not make bus activated clients aware of XDG_MENU_PREFIX=gnome- environment variable: Could not connect: Connection refused
> May 03 16:12:40 nixos gnome-session[947]: gnome-session-binary[947]: WARNING: Lost name on bus: org.gnome.SessionManager
> May 03 16:12:40 nixos gnome-session-binary[947]: WARNING: Lost name on bus: org.gnome.SessionManager
> May 03 16:12:40 nixos gnome-session-f[968]: Cannot open display: 
> May 03 16:12:41 nixos systemd[1]: session-c1.scope: Succeeded.
> May 03 16:12:41 nixos systemd[1]: Stopped Session c1 of user lightdm.
> May 03 16:12:41 nixos systemd-logind[768]: Removed session c1.
> ```
>
> Do you have any clue on what's happening and how to fix it? Here is the configuration.nix + derivations [config-deriv.zip](https://github.com/NixOS/nixpkgs/files/4570779/config-deriv.zip). You can test it running `nix-build '<nixpkgs/nixos>' -A vm -I nixos-config=./vm-configuration.nix` to reproduce this behavior.

Not that familiar with this part of stack, maybe @hedning will know more.
