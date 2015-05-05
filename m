From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] WIP: splitting packages into multiple outputs
Date: Tue, 05 May 2015 10:17:52 +0000
Message-ID: <7701.c99020014@nixpkgs.nixlore.dev>
In-Reply-To: <7701@nixpkgs.nixlore.dev>
References: <7701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7701#issuecomment-99020014
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I hope the key to making NixOS boot is in understanding these messages:

```
systemd[722]: Failed at step CHDIR spawning /nix/store/i1k1qs79ib9674mgdh9vw6xjbzxlhyb5-coreutils-8.23/bin/rm: No such file or directory
```

I don't understand that &ndash; the executable does exist on that path, and that path `pkgs.coreutils` is (still) in the default list of packages to be visible by systemd services. Moreover, only `pkgs.coreutils.info` output was added in this branch, as the rest are just the executables and locales (and man pages, but we typically want them and they are relatively small).
