From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildbot tests failing on 18.09
Date: Tue, 19 Feb 2019 17:20:39 +0000
Message-ID: <56053.c465227427@nixpkgs.nixlore.dev>
In-Reply-To: <56053@nixpkgs.nixlore.dev>
References: <56053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56053#issuecomment-465227427
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like `buildbot` was never successfully built on release 18.09 branch: https://hydra.nixos.org/job/nixos/release-18.09/nixpkgs.buildbot.x86_64-linux/all?page=1

Initially (at 18.09 tag) it didn't evaluate:
```
error: pylint-2.1.1 not supported for interpreter python2.7
```
Then `pylint` was backported in 0da77aaaf82, so build of `buildbot` started to be executed, but it was never fixed after that.

cc @nand0p @ryansydnor
