From: "wlhlm" <wlhlm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Use machinectl shell for nixos-container run/root-login instead of nsenter+su
Date: Thu, 22 Sep 2016 07:49:48 +0000
Message-ID: <18825.c248835066@nixpkgs.nixlore.dev>
In-Reply-To: <18825@nixpkgs.nixlore.dev>
References: <18825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18825#issuecomment-248835066
X-GitHub-Login: wlhlm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 The executable started by `systemd-run` has to be an absolute path (same applies for `machinectl shell`). This makes it kind of hard on NixOS where executables end up in various places in `/nix/store`, that's why I'm starting `/bin/sh` with `machinectl shell` and have that load `/etc/profile` to populate `$PATH`.

@groxxda I decided against `systemd-run` since it creates a transient service inside the container every time `nixos-container run` is run and I wonder if this has any kind of performance impact in case `nixos-container run` is used in a loop.

The `machinectl` man page recommends either, but for `systemd-run` it says:

> Note that systemd-run(1) may be used in place of the shell command, and allows more detailed, low-level configuration of the invoked unit. **However, it is frequently more privileged than the shell command.**

So, not sure what's more desirable here.
