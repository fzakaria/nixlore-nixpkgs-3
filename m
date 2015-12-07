From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib: add toposort, nixos: use toposort for fileSystems to properly support bind and move mounts
Date: Mon, 07 Dec 2015 11:41:48 +0000
Message-ID: <11484.c162498144@nixpkgs.nixlore.dev>
In-Reply-To: <11484@nixpkgs.nixlore.dev>
References: <11484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11484#issuecomment-162498144
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(Edit's don't get mailed, can you please not use them except for typos,
not whole paragraphs?)

My point is that this PR is not broken, because

1) it solves a problem that can not be solved in any other way except
   putting the whole systemd into `initrd` (I would be happy if someone
   did this, I waited long enough, but, AFAIK, that effort is dead),

2) any other solution (including systemd in initrd) is bound to be as
   "broken" since it's gonna use the same inputs and algorithms.
