From: "chaoflow" <chaoflow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Pure Python Proposal: add --no-deps to builder and set allow-hosts=None
Date: Fri, 23 Nov 2012 17:46:40 +0000
Message-ID: <185.c10666090@nixpkgs.nixlore.dev>
In-Reply-To: <185@nixpkgs.nixlore.dev>
References: <185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185#issuecomment-10666090
X-GitHub-Login: chaoflow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We updated the [python branch](https://github.com/chaoflow/nixpkgs/) to:
- always-unzip
- disabled download during build via distutils.cfg
- enable overwriting of installCommand to "easy_install --no-deps --prefix=${out} ." - should be possible already in master
- create pth files for propagated inputs
- provide a recursive pth loader, not used by default
- make pdb available

The branch contains solutions for what was targeted here and is not changing the way python wrappers are built, in contrast to the reverted python patches earlier this year.

python = python-merge + hydra config for python-rework jobset.

Hydra got stuck on an earlier evaluation error, not sure whether it will recover itself:
http://hydra.nixos.org/jobset/nixpkgs/python-rework

Once hydra is done building this, I will switch to use the branch for my system and think it would be great if all of us who are interested in getting it merged would do so.
