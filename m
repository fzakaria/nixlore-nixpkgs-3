From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.customisation: use findFirst in callPackageWith error path
Date: Thu, 24 Dec 2026 15:51:37 +0000
Message-ID: <606878.c8038497134@nixpkgs.nixlore.dev>
In-Reply-To: <606878@nixpkgs.nixlore.dev>
References: <606878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606878#issuecomment-8038497134
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing after multi-size benchmarking: `lib.lists.findFirst` uses a pure-Nix `foldl'` wrapper over the full list rather than short-circuiting, so on the cheap `!fargs.${name}` predicate it allocates +8.8% to +22.5% more memory than `builtins.filter`.
