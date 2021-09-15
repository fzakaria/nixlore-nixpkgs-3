From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-udev-settle.service is overused
Date: Wed, 15 Sep 2021 09:25:00 +0000
Message-ID: <73095.c919852673@nixpkgs.nixlore.dev>
In-Reply-To: <73095@nixpkgs.nixlore.dev>
References: <73095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73095#issuecomment-919852673
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding `lock-kernel-modules.nix`, I see a few options:

1. simply run `udevadm settle` as part of the script run by the `disable-kernel-module-loading` unit
2. turn it into a timer that runs a configurable time after boot. An admin of a given system would say "90 seconds after boot" is when it should look down.
3. introduce a new target that we're booting to instead of the regular `multi-user.target` that pulls in `systemd-udev-settle` after the "normal" target

Option 1 seems like the most straight-forward option to me.
