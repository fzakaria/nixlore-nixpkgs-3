From: "lobre" <lobre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Xfce with I3 doesn't display properly
Date: Wed, 23 Aug 2023 07:41:42 +0000
Message-ID: <43714.c1689448922@nixpkgs.nixlore.dev>
In-Reply-To: <43714@nixpkgs.nixlore.dev>
References: <43714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43714#issuecomment-1689448922
X-GitHub-Login: lobre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It has been a long time since this issue was created but from what I understand, the `noDesktop` was implemented to have a different window manager on top of xfce. And in this case, the `xfce4-panel` is **not started**.

https://github.com/NixOS/nixpkgs/blob/91a22f76cd1716f9d0149e8a5c68424bb691de15/nixos/modules/services/x11/desktop-managers/xfce.nix#L130

Maybe starting the panel should have its own option so that people have the choice to **not start** the overall desktop but still start the panel. As of today, using xfce with i3 while using xfce panel is not a supported behaviour.

The only option is to use the i3 panel (or a custom one such as polybar). I am not sure that it defeats the purpose totally as you still benefit from the whole desktop environment such as sound, network applets, the launcher or the notification panel. Some people want this and still use i3status (and that's why it was implemented like this).

Also more information here in the section "Using as a desktop manager and not a window manager":

https://nixos.wiki/wiki/Xfce
