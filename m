From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Disable networking.firewall by default
Date: Mon, 15 Feb 2016 20:51:54 +0000
Message-ID: <12957.c184388492@nixpkgs.nixlore.dev>
In-Reply-To: <12957@nixpkgs.nixlore.dev>
References: <12957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12957#issuecomment-184388492
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Many have often wondered why we have this thing called dbus which does; things.
> People are also asking why we need kdbus which as I understand it; does some other things.
> Try adding a portcullis and a retractable bridge to each of the gates in your castle analogy (as would be the norm for most medieval castles) if you follow.

In case of `dbus`, we need it because `systemd` depends on it, so it is not an _unnecessary_ dependency.

And the reason why most installers of other distros enable it by default is that they tend to enable services on installation (like for example Debian does or at least has done in the past). NixOS however doesn't have a notion of "installation" but a `configuration.nix` where we can _exactly_ state what we want to run.

But anyway, I guess in respect to #12987, let's at least get rid of `nf_conntrack`, because that's a module we really don't need for just blocking ports programs _may_ run at random.
