From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qt*: Failing builds with nix-build, success in nix-shell
Date: Tue, 13 Mar 2018 11:48:28 +0000
Message-ID: <36903.c372638609@nixpkgs.nixlore.dev>
In-Reply-To: <36903@nixpkgs.nixlore.dev>
References: <36903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36903#issuecomment-372638609
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem with busybox might happen if configure has done something wrong before even generating the Makefile because it assumes something non-POSIX.

>I'm not sure how to check which shell is in `nix-build`, but in `nix-shell` it's bash.

In nix-build you can add a `/bin/sh --help` call somewhere and check the log. You could in principle add an `exit 1` after that call, to avoid needing to search the logs.
