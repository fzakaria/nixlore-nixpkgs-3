From: "edanaher" <edanaher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] init: pebble-sdk at 4.5
Date: Wed, 05 Apr 2017 14:41:03 +0000
Message-ID: <23445.c291883046@nixpkgs.nixlore.dev>
In-Reply-To: <23445@nixpkgs.nixlore.dev>
References: <23445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23445#issuecomment-291883046
X-GitHub-Login: edanaher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm a bit confused by that [failing travis-ci build](https://travis-ci.org/NixOS/nixpkgs/builds/212494230); it's failing with the following 
```
error: a ‘aarch64-linux’ is required to build ‘/nix/store/yf3mids7kd7gwxbfpl2mkrd9wydl7h8j-binutils-2.28.drv’, but I am a ‘x86_64-linux’
```
But when I build locally (on x86_64), the sdk builds just fine, as does the nox-review command given in the PR checklist.  And if I try to run the command from travis-ci (travis-nox-review-pr.sh), it fails due to a missing /nixos/release.nix.

Can I get a hand either with possible causes of the error or with how to reproduce it?
