From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ecryptfs: enable building without python2 support
Date: Sat, 23 May 2020 23:10:52 +0000
Message-ID: <84515.c633152214@nixpkgs.nixlore.dev>
In-Reply-To: <84515@nixpkgs.nixlore.dev>
References: <84515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84515#issuecomment-633152214
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It is hardly usable to any python package unless toPythonModule is used.

Indeed, I just learned that this:
```
find $(nix-build -E "with import <nixpkgs> {};python3.withPackages (_: [ecryptfs])" -I nixpkgs=$PWD)/lib/ | grep ecryptfs
```
Doesn't work also without this PR.
