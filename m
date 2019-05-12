From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] replace deprecated usage of PermissionsStartOnly (part 2)
Date: Sun, 12 May 2019 23:05:38 +0000
Message-ID: <56265.c491636865@nixpkgs.nixlore.dev>
In-Reply-To: <56265@nixpkgs.nixlore.dev>
References: <56265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56265#issuecomment-491636865
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hah, found out why I couldn't reproduce on systemd 242!

[Every other unit part of `sysinit.target` that uses `PrivateTmp=yes` also pulls in `systemd-tmpfiles-setup.service` as a `After=` dependency](https://github.com/systemd/systemd/blob/master/src/core/unit.c#L1021-L1030).

This explains why https://github.com/NixOS/nixpkgs/pull/56265#issuecomment-491546026 can't be reproduced with systemd 242 anymore - https://github.com/andir/systemd/commit/51077a9c021431437d426037c2a8281cc21df38c became ineffective, as `systemd-tmpfiles-setup.service` is pulled in by at least `systemd-timesyncd.service` too.

We could now go hunt for everything else pulling in `systemd-tmpfiles-setup.service` into `sysinit.target`, but I still think having `systemd-tmpfiles-setup.service` part of `sysinit.target` is the right thing to do, and instead of working against that, mountpoints requiring some sort of networking (like nixops with `send-keys`) should have the `_netdev` fstab option and be part of `remote-fs.target` as explained above.

See https://github.com/NixOS/nixpkgs/pull/57677#issuecomment-491586473 for another example, on why we want to run systemd-tmpfiles as early as possible.
