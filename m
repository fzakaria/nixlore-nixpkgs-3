From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME3 on master lacks ability to "Log Out"
Date: Fri, 17 Feb 2017 22:42:27 +0000
Message-ID: <22820.c280786707@nixpkgs.nixlore.dev>
In-Reply-To: <22820@nixpkgs.nixlore.dev>
References: <22820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22820#issuecomment-280786707
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, it looks like a new (intended) behaviour in GNOME. If I add another user to my system, the user menu (with logout button) appears. But if I remove that user, the menu disappears.

It is actually possible to test this "live". Add/remove user in /etc/nixos/configuration.nix and run ```nixos-rebuild test```. The user menu / logout button (dis)appears immediately.

I guess it makes a bit sense to disable logout when there is only a single user (although I'd prefer to always have it there, for consistency), but the user menu also contains "Account Settings". So they are killing that shortcut too...

Glad to see that this is not a NixOS issue as I first thought.
