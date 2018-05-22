From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Investigate using upstream desktop session files
Date: Tue, 22 May 2018 19:13:11 +0000
Message-ID: <39871.c391108038@nixpkgs.nixlore.dev>
In-Reply-To: <39871@nixpkgs.nixlore.dev>
References: <39871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39871#issuecomment-391108038
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I like the idea of using `XDG_DATA_DIRS`, but for some reason not a single display manager does that by default. They would all require patches apart from lightdm, which can be configured to look for session files in a `:` separated list of directories. The rest will only look at a single directory for xsessions and one for wayland sessions (gdm looks in a few more directories for xsessions). So there might be too much friction against upstream :frowning_face: 

Using pam/systemd to deal with the environment seems like good idea, so we could simplify and possibly remove the huge session script. We could use the wayland sessions as a testing ground for using upstream desktop files perhaps? Though it might just bring more complexity than it's worth to support both at the same time, not sure if it's easy to get pam to do different stuff depending on the session being launched. Also not sure how to deal with launching eg. dbus and pulseaudio?

Another complication using upstream session files might be launching desktop environments with a custom window manager? Though that isn't a problem with wayland.

Somewhat off topic, I'm guessing the most straightforward way of adding wayland support would be bypassing the existing xsession system since it's quite intricate and adds X specific things in a lot of places.

So simply make a separate store path for wayland .desktop files (eg. `/nix/store/*wayland-sessions/wayland-sessions/`) populated using a separate `waylandSession` option. The `waylandSession` wouldn't need to be consolidated in a shared script like `xsession`, but could rather be desktop specific, possibly with some shared defaults that launches dbus etc. Does that seem like a reasonable way to go?
