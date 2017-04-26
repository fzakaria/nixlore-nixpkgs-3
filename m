From: "womfoo" <womfoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] update asterisk-stable and asterisk-lts
Date: Wed, 26 Apr 2017 12:23:59 +0000
Message-ID: <25241.c297388920@nixpkgs.nixlore.dev>
In-Reply-To: <25241@nixpkgs.nixlore.dev>
References: <25241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25241#issuecomment-297388920
X-GitHub-Login: womfoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for reviewing @yorickvP and yeah i forgot to mention about the MD5 verification.

The upstream makefile [now downloads an MD5SUM.TXT ](https://github.com/asterisk/asterisk/blob/12dde3b568ff3e44527b73f61b073f902edfb10f/third-party/pjproject/Makefile#L101) next to the pjsip package url.

I propose removing this step instead of maintaining another hash each time we bump versions.
