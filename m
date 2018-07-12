From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix neovim PYTHONPATH handling
Date: Thu, 12 Jul 2018 14:07:28 +0000
Message-ID: <43388.c404524553@nixpkgs.nixlore.dev>
In-Reply-To: <43388@nixpkgs.nixlore.dev>
References: <43388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43388#issuecomment-404524553
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why set PYTHONPATH to begin with? I mean, isn't it expected behaviour that PYTHONPATH can break things. How about using nix-shell -p "python.withPackages(ps: with ps; numpy)" which is the recommended solution? Would the issue then still exist?

Indeed this way the issue disappears. But for example, I discovered this issue with pypi2nix, so current tooling sometimes uses PYTHONPATH.
