From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: TZDIR not set in gnome3 session
Date: Sun, 12 Jul 2020 15:31:31 +0000
Message-ID: <86730.c657237827@nixpkgs.nixlore.dev>
In-Reply-To: <86730@nixpkgs.nixlore.dev>
References: <86730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86730#issuecomment-657237827
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, tested with and without the service override and it looks like the service override is indeed the problem in some way (`environment = mkForce {}` isn't the problem though, removing that still leaves you without `TZDIR`).

It's pretty strange though. Looking at `/proc/${pidof gnome-shell}/environ` it does indeed lack `TZDIR`, but correctly have the full `LOCALE_ARCHIVE` from the service override (ie. full path, no symlink). No idea what makes `TZDIR` special here tbh?

`systemctl --user show-environment` have the correct environment (ie. `TZDIR=/etc/zoneinfo/`) exported by gnome-session before launching gnome-shell.

Not sure what's going on here tbh, but since the service override isn't a necessity I guess we should disable it for now.

> What is the difference between wayland gnome-shell and sway in regard to how the session is started?

On wayland the session is responsible for setting up the environment, gnome-shell does that through `gnome-session` (running a login shell with the users preferred shell and exporting the result to the `systemd --user process`), while sway will probably do it in some other way.
