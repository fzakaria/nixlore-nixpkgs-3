From: "vanschelven" <vanschelven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvie/vim-flake8: init at 2018-09-21
Date: Wed, 03 Oct 2018 20:12:59 +0000
Message-ID: <47774.c426784258@nixpkgs.nixlore.dev>
In-Reply-To: <47774@nixpkgs.nixlore.dev>
References: <47774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47774#issuecomment-426784258
X-GitHub-Login: vanschelven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should we also set a default value for https://github.com/nvie/vim-flake8/blob/master/autoload/flake8.vim#L73 or is this better left to the user?

Using the package when `python36Packages.flake8` is installed "just works", from which I conclude that the already existing default value works well with the rest of Nix. I have briefly considered creating an explicit dependency to a flake8 package, but I have some doubts as to whether that would work. I imagine that a user may actually care about installing a specific version of flake8, e.g. one specific for Python 2.
