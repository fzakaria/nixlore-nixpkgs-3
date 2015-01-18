From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Enables /etc/rc.local compatibility via systemd
Date: Sun, 18 Jan 2015 19:19:57 +0000
Message-ID: <5825.c70421339@nixpkgs.nixlore.dev>
In-Reply-To: <5825@nixpkgs.nixlore.dev>
References: <5825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5825#issuecomment-70421339
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, what is the point of writing a file called `/etc/rc.local` and have systemd execute that instead of writing the commands into the systemd unit directly? What advantage do we gain by having `/etc/rc.local` symlink to the store instead of executing the script directly from the store?

An alternative inspection path, so you can see same things in the same
place as on some other systems (where it doesn't break Nix usage).

Yes, I have /usr/bin/env symlink on my system.
