From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: run make install in parallel
Date: Mon, 16 Dec 2019 17:13:14 +0000
Message-ID: <75696.c566154411@nixpkgs.nixlore.dev>
In-Reply-To: <75696@nixpkgs.nixlore.dev>
References: <75696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75696#issuecomment-566154411
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems weird! Is Linux building things in the install phase? I always assumed that `make install` would just do `install` / `cp` so that cores wouldn't make a difference, and the bottleneck would be IO.

If this is a common experience, perhaps we should set this everywhere for `make install` when `enableParallelBuilding` is set (or add an `enableParallelInstalling` option).
