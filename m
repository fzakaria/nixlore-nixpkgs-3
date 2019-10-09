From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] systemd: add systemd-importd
Date: Wed, 09 Oct 2019 21:08:48 +0000
Message-ID: <70352.c540199015@nixpkgs.nixlore.dev>
In-Reply-To: <70352@nixpkgs.nixlore.dev>
References: <70352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70352#issuecomment-540199015
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That seems reasonable. Do we have any other `systemd-*` component which is seperated from the `systemd` base expression?
X11 is not in question, that was plain wrong by me (though `gpg` is, for the sake of signed images).

Would you prefer a split derivation (with a var which optionally enables `systemd-importd`) or a more or less completely separated expression? What is it that makes being dependent on `gpg` bad?
Btw: b7b78a0 is fully functional:
+ `machinectl import-tar` works
+ `machinectl pull-tar` works (Inlcuding check of `pgp` signature and checksum
+ `machinectl start`` and so on works too.

So this branch may be considered a full fix to #70348 .

Btw 2:
Debian ([via `systemd`](https://packages.debian.org/buster/systemd) ) and Archlinux ([via `pacman`](https://www.archlinux.org/packages/core/x86_64/pacman/)) for example depend on `gpg` for their base system. Interestingly, debian has `systemd` and `systemd-container` (so they split apart the `nspawn` stuff into a separate package), but `gpg` is a dependency of the `systemd` package. Obviously this might be related to their use of `gpg` in their chain of trust, but nonetheless having `gpg` in the base system doesn't seem to be terrible unpopular.
