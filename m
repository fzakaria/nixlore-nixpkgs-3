From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS in Windows Store for Windows Subsystem for Linux (WSL)
Date: Fri, 13 Sep 2019 14:13:55 +0000
Message-ID: <30391.c531253381@nixpkgs.nixlore.dev>
In-Reply-To: <30391@nixpkgs.nixlore.dev>
References: <30391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30391#issuecomment-531253381
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just as a recap:

* WSL2 works more like a container than a real VM. You don't get to choose the linux kernel and there is no init system.
* NixOS is designed to run like a real linux distro, with a bootloader, selection of kernel and systemd as it's init system. Most NixOS modules depend on systemd to work properly.

I just wanted to communicate clearly that it's not just a small patch away.

From there, there are two routes possible:

1. The short and hacky route. It's possible to override the nixos modules to make it mostly work. This is what [arion](https://github.com/hercules-ci/arion) does for example. The main downside is that things will never be 100% compatible and prone to break during channel updates.
2. The proper route. This would require to go an split NixOS up properly. Define a common interface for cross-init systems. Mark modules that only works on "NixOS Linux" (vs "NixOS WSL2").

IMO option (2) is much better to avoid giving a false expectations. It's definitely a project but it's not completely insurmountable to do.
