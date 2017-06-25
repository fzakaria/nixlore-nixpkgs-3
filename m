From: "splack" <splack@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 17.03's nixStable can't be used to build 17.03
Date: Sun, 25 Jun 2017 06:26:39 +0000
Message-ID: <26600.c310885401@nixpkgs.nixlore.dev>
In-Reply-To: <26600@nixpkgs.nixlore.dev>
References: <26600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26600#issuecomment-310885401
X-GitHub-Login: splack
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like coreutils-8.27 fails to build due to the install tests too due to this.

```
FAIL: tests/install/install-C
=============================

ginstall: the --compare (-C) option is ignored when you specify a mode with non-permission bits
ginstall: cannot change permissions of 'b': Operation not permitted
ginstall: the --compare (-C) option is ignored when you specify a mode with non-permission bits
ginstall: cannot change permissions of 'b': Operation not permitted
ginstall: options --compare (-C) and --preserve-timestamps are mutually exclusive
Try 'ginstall --help' for more information.
ginstall: options --compare (-C) and --strip are mutually exclusive
Try 'ginstall --help' for more information.
FAIL tests/install/install-C.sh (exit status: 1)
```
