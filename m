From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ledger-autosync: init at 0.2.3
Date: Thu, 14 Jan 2016 08:22:46 +0000
Message-ID: <12367.c171569763@nixpkgs.nixlore.dev>
In-Reply-To: <12367@nixpkgs.nixlore.dev>
References: <12367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12367#issuecomment-171569763
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are actually many opinions on that topic Several days ago there was for instance again a discussion on the mailing list about flattening the repository and doing with less grouping.

[I would prefer](https://github.com/NixOS/nixpkgs/issues/11567) to have all Python packages, and at the very least all those available via PyPI, in `python-packages.nix` because it's more convenient from a maintenance point of view, because it allows you more easily to use a different Python version of the package, and because it reduces the chance on certain errors when used in combination with other Python packages. And hopefully someday we have a fully functioning `pypi2nix`. It would then be a waste if you still had to update packages manually because they were put in a different part of the repository :)
