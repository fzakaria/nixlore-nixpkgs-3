From: "nshalman" <nshalman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RFC: Live environment with nix store included in initrd
Date: Fri, 15 Apr 2016 13:09:22 +0000
Message-ID: <14538.c210459186@nixpkgs.nixlore.dev>
In-Reply-To: <14538@nixpkgs.nixlore.dev>
References: <14538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14538#issuecomment-210459186
X-GitHub-Login: nshalman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's actually easier than I thought it would be. The essence of it is in the following change: https://github.com/nshalman/nixpkgs/commit/1ced0c949c34fe58cf3c7b8c9db71bdfe9268afb

We sidestep the need for stage1 by having /init be a link to the toplevel/stage2 init. A side effect of that is that the closure for the whole system ends up in the initrd so there's no need for the squashfs.

I've squashed that change into a new branch which also includes @bobvanderlinden's test code (in its own commit for credit purposes :wink:) which is here: https://github.com/NixOS/nixpkgs/compare/master...nshalman:netboot-v3

Edit: Sorry for the false closure, accidentally hit the wrong button on the web page.
