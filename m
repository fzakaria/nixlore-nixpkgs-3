From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Disable nscd caching
Date: Wed, 21 Nov 2018 15:35:40 +0000
Message-ID: <50316.c440708144@nixpkgs.nixlore.dev>
In-Reply-To: <50316@nixpkgs.nixlore.dev>
References: <50316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50316#issuecomment-440708144
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Invalidating caches in such a way that it will not cause race conditions for systemd is going to be very tricky  https://github.com/systemd/systemd/issues/10740   . Given that the only scenario in which caching of users is actually beneficial  we actually already _disable_ `nscd` caching (namely, when something like `sssd` is used to allow for LDAP users and netgroups), I don't see a clear benefit of keeping it enabled. 

Furthermore, I would argue that we can disable it for `hosts` as well, and just enable `systemd-resolved` by default. Then `resolved` can do appropriate caching (And invaliate host entries based on the actual `TTL` info).   `nscd` just doesn't seem to be the right level to do caching, caching in the appropriate nss modules instead seems like a saner design choice to me.

If that is too controversial,  _at least_ lets keep it disabled for the `passwd` database, such that `systemd` doesn't bug out (which as the original reason I opened this PR, and isn't fixed by the currently reverted commit)
