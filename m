From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] setup: get enableParallelBuilding compatible with bmake
Date: Mon, 30 Apr 2018 16:43:00 +0000
Message-ID: <39699.c385456467@nixpkgs.nixlore.dev>
In-Reply-To: <39699@nixpkgs.nixlore.dev>
References: <39699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39699#issuecomment-385456467
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> From what I can tell this should be okay because load average already should default to the value set by "-j". Need more research on whether this is correct.

I think that `-j2 -l2` and `-j2` are not equivalent. For example, if you only have 2 cores, and you launch 2 such builds, with the former you get a load of 2, and with the latter you get a load of 4 (2 for each build).
So preserving `-l` when supported by make would be nice.
