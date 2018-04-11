From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mopidy: Include pip modules with the installation of mopidy
Date: Wed, 11 Apr 2018 15:40:40 +0000
Message-ID: <38758.c380498634@nixpkgs.nixlore.dev>
In-Reply-To: <38758@nixpkgs.nixlore.dev>
References: <38758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38758#issuecomment-380498634
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That will probably not happen, with the reasons being
- incompatibility with the Nix principle of reproducible builds (you don't know in advance which version is installed by `pip`)
- security (installing any software from PyPI is definitely a security risk)

That said, you have two options:
- package the python packages yourself and open PRs in this repo (better option because everyone can use the new packages)
- use https://github.com/garbas/pypi2nix or similar tools
