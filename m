From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] installer: simple PXE bootable NixOS installer
Date: Fri, 29 Apr 2016 18:46:31 +0000
Message-ID: <14740.c215845608@nixpkgs.nixlore.dev>
In-Reply-To: <14740@nixpkgs.nixlore.dev>
References: <14740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14740#issuecomment-215845608
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This gives an eval error:

```
$ nix-build nixos/release.nix -A netboot --show-trace
error: value is a string while a set was expected, at /home/eelco/Dev/nixpkgs/nixos/release.nix:114:16
```

I think there have been some changes to `symlinkJoin`.
