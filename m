From: "tg-x" <tg-x@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tinc: enable chroot
Date: Wed, 10 Feb 2016 01:21:26 +0000
Message-ID: <12913.c182158418@nixpkgs.nixlore.dev>
In-Reply-To: <12913@nixpkgs.nixlore.dev>
References: <12913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12913#issuecomment-182158418
X-GitHub-Login: tg-x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Only problem this could cause is with running scripts. From the [documentation](http://tinc-vpn.org/documentation/Runtime-options.html):

> Note that tinc can’t run scripts anymore (such as tinc-down or host-up), unless it’s setup to be runnable inside chroot environment.

It would be possibly better to add an option to disable chroot, if any scripts require it (which can be added through environment.etc)
