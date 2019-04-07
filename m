From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] R: Workaround to make `which` a run-time dependency
Date: Sun, 07 Apr 2019 08:35:09 +0000
Message-ID: <58989.c480570581@nixpkgs.nixlore.dev>
In-Reply-To: <58989@nixpkgs.nixlore.dev>
References: <58989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58989#issuecomment-480570581
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @peti, @veprbl, but [stracing R showed](https://github.com/NixOS/nixpkgs/issues/58963#issuecomment-480100164) that R is indeed trying to access to `which` under `/nix/store`.

If that path *were* baked into the R executable (or any of its libraries), then Nix would recognize the run-time dependency. I don't know where that store path is coming from, but it's clearly not a part of the the R binary package, or else it could not possibly be missing at run-time.
