From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] systemd: build with cryptsetup support, add cryptsetup generators
Date: Sun, 12 Jul 2020 11:32:57 +0000
Message-ID: <66856.c657209616@nixpkgs.nixlore.dev>
In-Reply-To: <66856@nixpkgs.nixlore.dev>
References: <66856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66856#issuecomment-657209616
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I incorporated the commits from https://github.com/NixOS/nixpkgs/pull/88565 into this PR.

When built with `cmdlib` support (triggered by `dmeventd` as well), `lvm2` now doesn't expose the separate `lib`/`bin` outputs (as `cmdlib` is a nightmare w.r.t split outputs, as the library seems to invoke binaries again)

Not sure yet about how/if these should be squashed, but we can worry about that later.

The installer tests currently stall on some `udevadm settle`, which might suggest some of this doesn't yet work.

@ajs124 can you take a look? Also, not sure if I forgot anything from https://github.com/NixOS/nixpkgs/pull/88565 or the discussion around it.
