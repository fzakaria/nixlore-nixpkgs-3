From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Collecting systemd units execution times in NixOS tests
Date: Mon, 12 Nov 2018 18:01:12 +0000
Message-ID: <47883.c437974731@nixpkgs.nixlore.dev>
In-Reply-To: <47883@nixpkgs.nixlore.dev>
References: <47883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47883#issuecomment-437974731
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Synthetica9 it seems the commit 320c9c10de8489604c459127079f59a3ef4d8475 you introduce in staging break the evaluation of test `boot`:
```
$ git log -n1
commit 320c9c10de8489604c459127079f59a3ef4d8475 (HEAD)
Author: Patrick Hilhorst <git@hilhorst.be>
Date:   Wed Jun 6 22:04:35 2018 +0200

    make-derivation: use pname-version as default name if both are present

$ nix-instantiate nixos/tests/boot.nix
trace: version 19.03.git.320c9c1 does not appear in name nixos-version
error: assertion failed at /mnt/data/home/lewo/repos/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:189:18
(use '--show-trace' to show detailed location information)
```
Note this is just the result of a  `git bisect`, so, it could be wrong:/
