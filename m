From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jemalloc: 5.1.0 -> 5.2.0
Date: Wed, 24 Apr 2019 11:58:52 +0000
Message-ID: <59031.c486197969@nixpkgs.nixlore.dev>
In-Reply-To: <59031@nixpkgs.nixlore.dev>
References: <59031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59031#issuecomment-486197969
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `nix-review` shows that this breaks `mariadb`

And if in pkgs/top-level/all-packages.nix change to
`jemalloc = pkgs.jemalloc450.override ({ disableInitExecTls = true; });`
Example - https://github.com/Izorkin/nur-packages/blob/master/default.nix#L11
