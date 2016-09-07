From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dbus: [WIP] new version and socket activation
Date: Wed, 07 Sep 2016 09:52:57 +0000
Message-ID: <18382.c245231900@nixpkgs.nixlore.dev>
In-Reply-To: <18382@nixpkgs.nixlore.dev>
References: <18382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18382#issuecomment-245231900
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've just tried with xfce and restarting dbus restarts the session.

But without socket activation (and thus not using systemd to keep track of the service), killing dbus kills the xfce session, but as it isn't being auto-spawned, I'm left with just the desktop image and nothing else.

So we're actually better off with socket activation.
