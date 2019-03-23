From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] drawpile: add build options and split into multiple top-level attrs
Date: Sat, 23 Mar 2019 14:51:38 +0000
Message-ID: <57573.c475876073@nixpkgs.nixlore.dev>
In-Reply-To: <57573@nixpkgs.nixlore.dev>
References: <57573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57573#issuecomment-475876073
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> adding two extra args to enable/disable the optional deps

I'm not convinced there is such a big value in having knobs to fine tune all these optional dependencies. I think we usually enable all optional stuff unconditionally for maximal convenience. If someone doesn't want to build with `giflib` they can always use `drawpile.override { giflib = null; }`. You can mention what dependencies are optional in a comment, this should be more than enough for an advanced user.

> just adding a -server-headless variant so hydra can build it

This sounds good. If you expect that most people would rather use either a full gui client and server or a headless server install then it greatly reduces number of options that we need to provide. We can keep `-kis` variant if you think you need it.
