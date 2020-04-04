From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 3 B+ doesn't boot on kernel 5.4.23
Date: Sat, 04 Apr 2020 08:10:04 +0000
Message-ID: <82455.c608993659@nixpkgs.nixlore.dev>
In-Reply-To: <82455@nixpkgs.nixlore.dev>
References: <82455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82455#issuecomment-608993659
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i can confirm that my Raspberry Pi 3B+ with [build 115752495](https://github.com/NixOS/nixpkgs/pull/83301/files#diff-f04df51e5409f2d9431186c36d042339R37) boots

there's some odd stuff going on with video output though
- if connected to an active hdmi to vga adapter and then to power, it shows the entire boot process
- if connected to a monitor via a passive hdmi to dvi adapter and then to power, the display gets stuck at displaying `starting kernel...`, but it does boot
- if power is applied (for >1 minute for in this case), and then hdmi directly to an hdmi tv, it starts showing its boot from the start, i can't confirm if it was booted already
- if power is applied, and nothing else, then a keyboard, sshd enabled and a password set (blindly), and then ethernet, i can log in via ssh
  - no video output is available on either hdmi to dvi or hdmi to vga, i did not try it on the hdmi tv
