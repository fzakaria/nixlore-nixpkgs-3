From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] binutils, build-fhs-userenv: make use of ld fallback
Date: Tue, 16 Apr 2019 19:55:36 +0000
Message-ID: <59595.c483819863@nixpkgs.nixlore.dev>
In-Reply-To: <59595@nixpkgs.nixlore.dev>
References: <59595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59595#issuecomment-483819863
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It turns out this doesn't actually work, since it changes the configuration of the static linker (`ld`) instead of the dynamic one (`ld.so`, apparently part of `glibc`). I'm currently trying a solution that changes the dynamic linker.

The dynamic linker [usually](http://www.linuxfromscratch.org/lfs/view/8.0-systemd/chapter06/glibc.html) reads `/etc/ld.so.conf` for its default search path. That is disabled on nixos. On my current attempt I instead make it look at `/etc/nix-ld.so.conf`. That avoids the risk of accidentally picking up a non-nix configuration file while still allowing `buildUserFHSEnv` and similar to opt in.

What do you think about that?
