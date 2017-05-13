From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python 3.6 depends on ld at run-time
Date: Sat, 13 May 2017 16:14:40 +0000
Message-ID: <25763.c301258035@nixpkgs.nixlore.dev>
In-Reply-To: <25763@nixpkgs.nixlore.dev>
References: <25763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25763#issuecomment-301258035
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that this was already bugged before; Python (all versions) [also tries to use the following programs](https://hg.python.org/cpython/rev/385181e809bc#l1.21), none of which are available in `nix-shell --pure -p python36`:

* `/bin/ldconfig`
* `gcc`
* `objdump`
