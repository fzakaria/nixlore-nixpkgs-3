From: "chkno" <chkno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/stunnel: Fix CA files
Date: Sun, 13 Sep 2026 08:13:44 +0000
Message-ID: <63029.c5652150549@nixpkgs.nixlore.dev>
In-Reply-To: <63029@nixpkgs.nixlore.dev>
References: <63029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63029#issuecomment-5652150549
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, wait, my mistake: stunnel config directives are case-insensitive: All [option name comparisons are done with `strcasecmp`](https://fossies.org/linux/misc/legacy/stunnel-5.79.tar.gz/stunnel-5.79/src/options.c#l_1705).  So using `CAFile` instead of `CAfile` is fine as long as everyone agrees.

But if the same option is specified with different letter cases, instead of merging or conflicting, they're just both passed and then the one that happens to appear last in the config is the one that is used.  This is not great.  I'll prepare a PR to add an assertion against this.
