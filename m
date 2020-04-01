From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OfBorg down
Date: Wed, 01 Apr 2020 06:23:25 +0000
Message-ID: <83929.c607059356@nixpkgs.nixlore.dev>
In-Reply-To: <83929@nixpkgs.nixlore.dev>
References: <83929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83929#issuecomment-607059356
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There seems to be also an error in nixpkgs, where building nixos results in infinite recursion, but it seems to be independent of this issues, as error persists, even if i rebase on nixos-unstable branch??

```
[xtruder@redacted:~/projects/nixpkgs]$ ((75a164ef4c1...)) nix-build nixos/tests/memcached.nix
error: infinite recursion encountered, at /home/xtruder/projects/nixpkgs/lib/modules.nix:552:14
(use '--show-trace' to show detailed location information)
```
