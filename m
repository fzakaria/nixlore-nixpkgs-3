From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Investigate using upstream desktop session files
Date: Fri, 03 Aug 2018 21:01:09 +0000
Message-ID: <39871.c410375237@nixpkgs.nixlore.dev>
In-Reply-To: <39871@nixpkgs.nixlore.dev>
References: <39871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39871#issuecomment-410375237
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested wayland using the new upstream session support. Unsurprisingly the `/etc/gdm/Xsession` script isn't run when a wayland session is launched, and there's no wayland equivalent it seems. So we'll need to use PAM or systemd to populate the environment I think.

Did get it to run though after some troubles trying to patch in the `Xsession` script (which worked, but the session failed in the same manner as #32806). Simply fixing the `SessionManager` like in #32806 and wrapping gnome-session with `XCURSOR_PATH` was enough (in addition to installing wayland-sessions and patching gdm of course). Though without a useful environment obviously: https://github.com/hedning/nixpkgs/commit/1af76e63122ffbb99e6338928f601c6cbf0a22de
