From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postfix: make 2.11 the default, nixos: update postfix config for 2.11
Date: Wed, 07 Jan 2015 16:27:56 +0000
Message-ID: <5627.c69047456@nixpkgs.nixlore.dev>
In-Reply-To: <5627@nixpkgs.nixlore.dev>
References: <5627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5627#issuecomment-69047456
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And the problem with `fifo` is that using fifos between `postfix` and these two daemons changes corresponding inodes' mtimes every time `postfix` wakes them up. Which generates a disk write every minute and another one every five minutes for nothing.
