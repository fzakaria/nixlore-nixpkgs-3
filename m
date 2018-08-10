From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tcl/tk: 8.6.6 -> 8.6.8 and create library symlink
Date: Fri, 10 Aug 2018 02:58:09 +0000
Message-ID: <35069.c411960886@nixpkgs.nixlore.dev>
In-Reply-To: <35069@nixpkgs.nixlore.dev>
References: <35069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35069#issuecomment-411960886
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll try to get things moving a bit.

First off, built on top of current `nixpkgs-unstable`, `gitk` starts up, which I'll assume is a trivial tcl/tk package (now knowing much about tcl/tk).

![image](https://user-images.githubusercontent.com/132835/43934242-5a4e7364-9c1c-11e8-88f0-9757c114ff94.png)

Verified using `env -i NIXPKGS_ALLOW_UNFREE=1 nix-build -A gitAndTools.gitFull`, let's see what the CI thinks about that.

@GrahamcOfBorg build gitAndTools.gitFull

Also if you have any ideas of other tcl/tk, especially fiddly or non-trivial ones to test this on, I'm all ears.

There were questions about `--enable-64bit` which was added, looks like `nix-build -A pkgsi686Linux.gitAndTools.gitFull` built fine here.
