From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome-terminal: new windows doesn't inherit working directory of current terminal
Date: Fri, 15 Jun 2018 15:55:23 +0000
Message-ID: <40878.c397665156@nixpkgs.nixlore.dev>
In-Reply-To: <40878@nixpkgs.nixlore.dev>
References: <40878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40878#issuecomment-397665156
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some reason the above snippet doesn't "initialize" for me. I have to manually run ```source "${pkgs.gnome3.vte}/etc/profile.d/vte.sh"```. Weird. I even added some manual trace and see that vte.sh _is_ sourced. But still it doesn't work. I'm using bash, but perhaps I have some untracked stuff in .bashrc that is interfering? I'm currently unable to debug using the NixOS VM. ```nixos-rebuild build-vm && QEMU_OPTS="-m 4096" ./result/bin/run-*-vm``` stops in stage-1 at "mke2fs 1.44.1 (24-Mar-2018)".

EDIT: typo
