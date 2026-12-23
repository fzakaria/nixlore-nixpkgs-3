From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gnome-keyring: drop cap_ipc_lock wrapper
Date: Wed, 23 Dec 2026 17:15:54 +0000
Message-ID: <579163.r6483722928@nixpkgs.nixlore.dev>
In-Reply-To: <579163@nixpkgs.nixlore.dev>
References: <579163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579163#pullrequestreview-6483722928
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM. Disabling `useWrappedDaemon` by default also makes the package's D-Bus and autostart files usable without the module. They currently point at `/run/wrappers/bin/gnome-keyring-daemon`, which only the module creates.

On the `RLIMIT_MEMLOCK` concern, `ulimit -l` reports KiB[^1], so 8192 means 8 MiB, well above the 256 KiB threshold.

[^1]: https://man.archlinux.org/man/bash.1#ulimit~2
      > Values are in 1024-byte increments ...

Reviewed-by: ilkecan <ilkecan@users.noreply.github.com>
