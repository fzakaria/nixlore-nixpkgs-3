From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support sensible NixOS-on-EC2 startup from userdata
Date: Tue, 24 Mar 2015 23:00:45 +0000
Message-ID: <6662.c85730717@nixpkgs.nixlore.dev>
In-Reply-To: <6662@nixpkgs.nixlore.dev>
References: <6662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6662#issuecomment-85730717
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you going to modify configuration.nix? At the very least, that will break nixops, since there is no local configuration.nix by default and if it is it's not at all kept in sync with the nixops config. And automatic modification of manually maintained configuration files is generally tricky, what if you have multiple tools doing this and they step on each other, and your injection almost certainly will be ad-hoc.

When exactly should these changes happen? At activation time, at boot time? If at activation time, this will break nixos-rebuild test, since that activates the new config and is supposed to not permanently switch, yet you'll run nixos-rebuild switch and the new config will be activated permanently.

What about settings and environment of nixos-rebuild? If I run nixos-rebuild with NIX_PATH such tht I use my local nixpkgs checkout instead of the channel, will your postBootCommands pick that up? How?

This is just off the top of my head, there may be more specific issues. In general, I think the "evaluate the entire system statelessly" + "activate the entire system at once" + a strict separation between stages makes this kind of thing very difficult.
