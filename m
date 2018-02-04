From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix: fix config for echo/test on newer busybox
Date: Sun, 04 Feb 2018 22:11:17 +0000
Message-ID: <34597.c362944411@nixpkgs.nixlore.dev>
In-Reply-To: <34597@nixpkgs.nixlore.dev>
References: <34597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34597#issuecomment-362944411
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, so this is interesting:

Setting these properly (this PR) causes the sort of breakage behind #34592 
So maybe we shouldn't?

But if so we should remove the flags since they don't do anything as-is :).

The busybox breakage happens either way, for that we need to enable arith support-- see https://github.com/NixOS/nix/issues/1832 .
