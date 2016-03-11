From: "datakurre" <datakurre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python buildout is broken after change to use wheels internally
Date: Fri, 11 Mar 2016 06:22:06 +0000
Message-ID: <12141.c195214237@nixpkgs.nixlore.dev>
In-Reply-To: <12141@nixpkgs.nixlore.dev>
References: <12141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12141#issuecomment-195214237
X-GitHub-Login: datakurre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar The easiest way to fix the above, I think, would be to opt-out from wheels/pip removing setuptools namespace `__init__.py`s. What I read, that removal is there only to please packaging tools, which install all packages into single tree and break when to packages own same namespace `__ini__.py`. Although, could be hard to get a such option to upstream.

A good enough alternative would be to provide that bundle install (installing multiple Python packages as a single Nix-package) with option to select between wheel and legacy install. That would also fix issues with circular deps.
