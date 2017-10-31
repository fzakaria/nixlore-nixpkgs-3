From: "roastiek" <roastiek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdm: remove "getty@tty1.service" conflict definition
Date: Tue, 31 Oct 2017 19:18:02 +0000
Message-ID: <30893.c340877788@nixpkgs.nixlore.dev>
In-Reply-To: <30893@nixpkgs.nixlore.dev>
References: <30893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30893#issuecomment-340877788
X-GitHub-Login: roastiek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 Negative. You cannot mask "generator" service like that. I think I have finally found nice solution.
The `getty@tty1.service` is enabled by this line https://github.com/NixOS/nixpkgs/blob/4c263586f6d48996095d08a4dbfc4c32dbe1847f/nixos/modules/system/boot/systemd-lib.nix#L189
So making the tty number configurable or maybe the whole line optional will solve this.
I have set it to tty6 and removed everything about `getty@tty1.service` in configuration (so no conflicts) and it works for me (both boot and switch/test).

Correction: `getty@tty1.service` really get masked but somehow `getty@tty2.service` is started by `nixos-rebuild switch` instead. And that kills xserver with gdm, but only on first time.
Starting `getty@tty2.service` from cli has the same behavior. So you need start at least one getty before xserver to avoid problems with NVIDIA drivers.
