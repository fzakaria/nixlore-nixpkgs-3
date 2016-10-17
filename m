From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdeconnect: [WIP/RFC] let dbus activate via systemd
Date: Mon, 17 Oct 2016 14:21:58 +0000
Message-ID: <19622.c254221494@nixpkgs.nixlore.dev>
In-Reply-To: <19622@nixpkgs.nixlore.dev>
References: <19622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19622#issuecomment-254221494
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`kdeconnectd` is a user session service - this PR only deals with user sessions services.

But you are absolutely right, upstream _should_ be shipping all of this (they are shipping the dbus files but without the crucial SystemdService part).

The way I understand it is where KDE wants to go, but haven't yet (gnome has afaik already started).

We can however start slowly now. What I propose to do:
1. abstract my ugly hard-coded "solution" unto a proper derivation under `build-support`
2. use the abstracted function in the postInstall phase for `kdeconnectd`
3. if that works properly, convert other non-critical user services to this one at a time

Of course, one can also argue that this is not worth the effect as we simply need to wait for upstream but as I see this as a nix learning experience, I don't mind doing the work.

_update_: before I throw a lot of time after this, I would however like to get @ttuegel's input as the kde maintainer.
