From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] phpfpm service: one service per pool for isolation
Date: Thu, 26 Jan 2017 07:25:38 +0000
Message-ID: <22154.c275323514@nixpkgs.nixlore.dev>
In-Reply-To: <22154@nixpkgs.nixlore.dev>
References: <22154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22154#issuecomment-275323514
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice!

Couple of comments:

1) I imagine that the reason for not using instantiated services (phpfpm@foo.service) is due to NixOS's rather poor support for that, correct?
2) It might make sense to stick them all into the same slice: ```Slice=phpfpm.slice``` to allow resource allocations for all workers
3) Having a ```phpfpm.target``` that pulls in all the units and then have ```multi-user.target``` pull in ```phpfpm.target``` makes it a lot easier to stop/start all at one go
