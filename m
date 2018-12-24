From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lvm2: disable parallel building
Date: Mon, 24 Dec 2018 23:50:59 +0000
Message-ID: <52597.c449778829@nixpkgs.nixlore.dev>
In-Reply-To: <52597@nixpkgs.nixlore.dev>
References: <52597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52597#issuecomment-449778829
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>LLVM repeatedly (all-in-one).  I suspect often jobs ends up producing ~ 32x32
>processes stomping on each other's caches-- IIRC we ask make

That was also my suspicion. This should end up in rather high system load. I do not think this is problem for this particular PR but might cause some timing problems with some qemu nixos tests (?).
