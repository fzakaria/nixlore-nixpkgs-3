From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Segmentation fault when launching gnome-boxes
Date: Sat, 22 Dec 2018 12:01:00 +0000
Message-ID: <52611.c449565347@nixpkgs.nixlore.dev>
In-Reply-To: <52611@nixpkgs.nixlore.dev>
References: <52611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52611#issuecomment-449565347
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

b0ccd8b is cached, it failed a test randomly (the installer tests are being a pain at moment :(), but it's safe to use.

In general looking at [how many builds have failed/completed](https://hydra.nixos.org/jobset/nixos/trunk-combined) and [how many tests are sucessful](https://hydra.nixos.org/job/nixos/trunk-combined/tested#tabs-constituents) can give you a pretty good idea if a given commit is cached and usable. Then you do this:
```
cd path/to/nixpkgs/
git checkout <commit that looks>
nixos-rebuild boot/switch -I nixpkgs=.
```
This is a bit clunky, but at least workable if the channels are being pain (eg. due to random test failures).
