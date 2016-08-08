From: "michalrus" <michalrus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enabling persistent user instance systemd
Date: Mon, 08 Aug 2016 15:39:43 +0000
Message-ID: <3702.c238277206@nixpkgs.nixlore.dev>
In-Reply-To: <3702@nixpkgs.nixlore.dev>
References: <3702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3702#issuecomment-238277206
X-GitHub-Login: michalrus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@CMCDragonkai, sure, I was thinking where that code should go… and dunno.

As for making lingering immutable, I don’t know. The simple and good way would be to patch systemd to check whether the user is allowed to linger **not** in `/var/lib/systemd/linger/`, but somewhere in the `/nix/store/`. Then `sudo loginctl enable-linger someone` would fail on the syscall level, as the `/nix/store/` location would be immutable.

@joachifm, @globin, do you think my current solution is enough for nixpkgs? It’s in https://github.com/michalrus/dotfiles/commit/ebd5fa9583f82589f23531647aa677feb3f8d344#diff-4d353005ef5b3e37f33c07332b8523edR1 I’d rather have patched systemd, but all mentions of `/var/lib/systemd/linger` should be replaced in systemd’s runtime with some configurable directory in `/nix/store`. Makes it more complicated…

WDYT?
