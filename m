From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.tinycss2: 0.6.1 -> 1.0.2
Date: Sat, 13 Apr 2019 22:58:36 +0000
Message-ID: <59425.r226372251@nixpkgs.nixlore.dev>
In-Reply-To: <59425@nixpkgs.nixlore.dev>
References: <59425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59425#pullrequestreview-226372251
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

> * Drop Python 2.7, 3.3 and 3.4 support.

We should use the `disabled` parameter of `buildPython*` to respect this.
I'm seeing the expression set `LC_ALL = "en_US.UTF-8";` and that shouldn't be needed anymore.

Lastly this has `pytestrunner ` as a `setup_requires`. I'm partial to patching that away since it's only needed for testing. See [this patch](https://github.com/NixOS/nixpkgs/blob/5476f592c5674fafdf34f125eac63d0090e4df53/pkgs/development/python-modules/grandalf/no-setup-requires-pytestrunner.patch). Then it can be a `checkInputs` properly.
