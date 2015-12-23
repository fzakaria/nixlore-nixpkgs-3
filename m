From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Jenkins enhancement
Date: Wed, 23 Dec 2015 22:56:13 +0000
Message-ID: <11897.c167005229@nixpkgs.nixlore.dev>
In-Reply-To: <11897@nixpkgs.nixlore.dev>
References: <11897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11897#issuecomment-167005229
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changed in c6b251f5d549f8d3dd877d0b086ae4f876bc5a2b. (And fixed a typo in b2d0886b37bc7a927c98a15430b3be3cbc4f81f7.)

Hm, there are several modules (and the programs they represent) that use "host" as a listening address. I mean, some modules define "host" and then pass it to the program like "bind_address = ${cfg.host}", but other programs use "host" themself in the CLI or configuration file. I'm not sure how strict we should be in converting "host" to "listenAddress" now :-/
