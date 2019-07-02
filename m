From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] knot-resolver: fix LUA_{PATH,CPATH}
Date: Tue, 02 Jul 2019 20:58:46 +0000
Message-ID: <64174.c507842070@nixpkgs.nixlore.dev>
In-Reply-To: <64174@nixpkgs.nixlore.dev>
References: <64174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64174#issuecomment-507842070
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I suppose some lua infra changes have broken this.  I'll have a closer look later.

BTW, you don't need to add custom root trust anchor file or explicitly enable DNSSEC validation &ndash; you get all that by default without these extra lua packages (via `dns-root-data` package, as the root TA rotates extremely slowly anyway).
