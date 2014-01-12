From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add kippo SSH honeypot service.
Date: Sun, 12 Jan 2014 12:13:57 +0000
Message-ID: <1407.c32121085@nixpkgs.nixlore.dev>
In-Reply-To: <1407@nixpkgs.nixlore.dev>
References: <1407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1407#issuecomment-32121085
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NixOS is a superset of Nixpkgs, which means that NixOS can see all of Nixpkgs, but Nixpkgs cannot see NixOS. This is necessary because people use Nixpkgs on all kinds of platforms, like Darwin, BSD, or even other Linux distributions, so we cannot assume that any of NixOS is available when building those packages,

The way to go is to make the `kippo` build configurable by passing all important run-time paths as arguments to the build function. Anyone who wants to install the package with non-default paths can then override those values on his/her local system. The NixOS module would do that, too; i.e. it would override the arguments passed to `pkgs.kippo` with those values defined by the user.

Note, however, that the best possible solution is to make all paths configurable at _run-time_. If kippo doesn't allow paths to be configured on the command line, the shell environment, or some config file, then this is a bug, IMHO, and you should probably contact upstream and ask that they extend the code appropriately.
