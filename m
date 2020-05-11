From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: loginctl attach fails with "Could not attach device: Read-only file system" message
Date: Mon, 11 May 2020 15:03:58 +0000
Message-ID: <86581.c626761047@nixpkgs.nixlore.dev>
In-Reply-To: <86581@nixpkgs.nixlore.dev>
References: <86581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86581#issuecomment-626761047
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@akamaus you could have set a custom systemd via `systemd.package` to try this out, so it wouldn't trigger a mass rebuild, but your approach obviously also worked, even though it's a bit more hacky ;-)

When it comes to "how to merge it":

The best way to fix this long-term would be to upstream a fix. I'm not sure if `/etc/udev/rules.d` would be writable in NixOS any time soon, nor should we just silently add a patch changing the path to some location that's wiped after a reboot.

IIRC, `systemd` already has some graceful fallbacks if `/` is mounted read-only. What about filing a PR to systemd, which falls back to `/run/udev/rules.d` (and emits a warning changes will be lost after a reboot) if it fails to create the rule inside `/etc`?
