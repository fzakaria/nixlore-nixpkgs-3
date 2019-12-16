From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.fpylll: fix arch tests
Date: Mon, 16 Dec 2019 22:25:10 +0000
Message-ID: <75796.c566273830@nixpkgs.nixlore.dev>
In-Reply-To: <75796@nixpkgs.nixlore.dev>
References: <75796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75796#issuecomment-566273830
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

those doctests look to just demonstrate the package itself, but I'm familiar with machine learning notebooks which will bring in stuff like tensorflow, pytorch, scikit-learn, and other monoliths which the complexity is not trivial.

The analogous validation in pypi is running setuptools.setup(), then dumping stuff in site-packages :/

EDIT: more fairly worded. The ownership of correctness is more on the package maintainer that their package's setup.py correctly reflects which package versions they are compatible with. And the package installer is not responsible for doing any validation.
