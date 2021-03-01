From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-udev-settle.service is overused
Date: Mon, 01 Mar 2021 12:35:15 +0000
Message-ID: <73095.c787915943@nixpkgs.nixlore.dev>
In-Reply-To: <73095@nixpkgs.nixlore.dev>
References: <73095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73095#issuecomment-787915943
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixos/modules/security/lock-kernel-modules.nix` is interesting.
It disable further loading of kernel modules at runtime, so it should run as late as possible to not interfere with udev doing any `modprobe`s.
Since the service doesn't really depend on any specific device, it's not easy to replace udev-settle...

ping @joachifm @emilazy
