From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Enable /etc/rc.local compatibility via systemd
Date: Mon, 19 Jan 2015 10:43:49 +0000
Message-ID: <5848.c70474613@nixpkgs.nixlore.dev>
In-Reply-To: <5848@nixpkgs.nixlore.dev>
References: <5848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5848#issuecomment-70474613
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR is not particularly useful in my humble opinion, because ...
1. it batches unrelated commands into one unit, so it's impossible to see their individual status codes.
2. it's impossible to specify the context in which these commands run. The documentation says "at the start of the NixOS", but this doesn't mean anything. I fear people will put code in here that depends on certain disks being mounted or certain services being started, and then they'll run into random race conditions and open issues with Nixos complaining that our code is broken.
3. I don't see why it's a good idea to write these commands to `/etc/rc.local` and have systemd execute them from there instead of putting the commands into the systemd unit directly.

:-1: from me. I'd certainly like to see point (2) addressed in the documentation of this option before I'd consider merging it. Also, the relationship to `boot.postBootCommands` should be documented (which has been pointed out before by @bjornfor and @7c6f434c).

Personally, I feel like NixOS shouldn't offer this "rc.local" hook. I'd rather add helper functions that make it easier to define one-shot units in `configuration.nix`.
