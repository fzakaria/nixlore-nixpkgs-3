From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.ncclient: refactor + init pythonPackages.selectors2
Date: Fri, 07 Sep 2018 14:05:18 +0000
Message-ID: <46186.c419450064@nixpkgs.nixlore.dev>
In-Reply-To: <46186@nixpkgs.nixlore.dev>
References: <46186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46186#issuecomment-419450064
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These are timing tests, this is  very machine dependent and non-deterministic and will be pretty useless on Hydra. So I think we should disable them completely. Upstream does that for Travis CI too:  https://github.com/SethMichaelLarson/selectors2/blob/master/tests/support.py#L135

Looks like an easy way for us to do the same without patching is to set a `TRAVIS` environment variable in `checkPhase`:  https://github.com/SethMichaelLarson/selectors2/blob/master/tests/support.py#L21.
