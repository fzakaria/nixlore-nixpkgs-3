From: "comsoi" <comsoi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: busybox in bootstrap-tools doesn't work in WSL
Date: Tue, 30 Jan 2024 04:32:38 +0000
Message-ID: <24954.c1916057118@nixpkgs.nixlore.dev>
In-Reply-To: <24954@nixpkgs.nixlore.dev>
References: <24954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24954#issuecomment-1916057118
X-GitHub-Login: comsoi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I wrote up a basic guide at https://nixos.wiki/wiki/Nix_Installation_Guide#Windows_Subsystem_for_Linux_.28WSL.29. Feel free to edit if you'd like. I think this issue might be able to be closed now.
> 
> ```
> Enabling additional executable binary formats: binfmt-supportupdate-binfmts: warning: unable to close /proc/sys/fs/binfmt_misc/register: Invalid argument
> update-binfmts: warning: unable to close /proc/sys/fs/binfmt_misc/register: Invalid argument
> failed
> ```
> 
> On Debian WSL1 it throws me a lot of errors, would this method still work or has it changed since then? @drewrisinger

I had a similar problem with Ubuntu 20.04 and solved it as follows:

Download the 'qemu-user-static' package: [qemu-user-static_2.11+dfsg-1ubuntu7_amd64.deb](https://launchpad.net/ubuntu/bionic/amd64/qemu-user-static/1:2.11+dfsg-1ubuntu7)
And install `sudo apt install./qemu-user-static_2.11+dfsg-1ubuntu7_amd64.deb`
