From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] conda: init at miniconda 4.3.11
Date: Wed, 07 Jun 2017 10:45:20 +0000
Message-ID: <26443.c306758819@nixpkgs.nixlore.dev>
In-Reply-To: <26443@nixpkgs.nixlore.dev>
References: <26443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26443#issuecomment-306758819
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure what exactly is meant by the suggestion "rename to miniconda" so I thought I'd give my comment: It's possible to add different installers for Miniconda vs Anaconda and Python 2 vs 3. So one could replace `conda-install` with four different installers `miniconda-install`, `miniconda3-install`, `anaconda-install` and `anaconda3-install` if wanted. The current `conda-install` is Python 3 miniconda installer. But in other places I would keep the term `conda` instead of renaming to `miniconda` because Miniconda is just a minimal installer for Conda and its dependencies. That is, I would keep the default path `~/.conda`, the command `load-conda-shell` and the package name `conda` as such.
