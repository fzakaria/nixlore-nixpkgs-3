From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] slurm: 17.11.5 -> 17.11.7, pyslurm: 20180427 -> 20180604
Date: Sun, 24 Jun 2018 20:55:42 +0000
Message-ID: <42536.c399786992@nixpkgs.nixlore.dev>
In-Reply-To: <42536@nixpkgs.nixlore.dev>
References: <42536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42536#issuecomment-399786992
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW it looks like `pyslurm` isn't running its test cases in the nix build with `setup.py`.  It looks like upstream ships a [./pyslurm/scripts/run_tests.sh](https://github.com/PySlurm/pyslurm/blob/master/.travis.yml#L94) that we could maybe invoke instead of the standard test run?

EDIT: Give me a minute, I'll see if I can get it running with a custom `checkPhase`.
