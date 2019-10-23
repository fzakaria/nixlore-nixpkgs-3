From: "singron" <singron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python: import errors namespace packages since setuptools egg/wheel change
Date: Wed, 23 Oct 2019 18:43:13 +0000
Message-ID: <71826.c545582243@nixpkgs.nixlore.dev>
In-Reply-To: <71826@nixpkgs.nixlore.dev>
References: <71826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71826#issuecomment-545582243
X-GitHub-Login: singron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmmm. I think https://github.com/NixOS/nixpkgs/commit/73d077ece9cdcdf48da859d9e30ae1e146a7326e seems to fix it.

I'm not sure how this ever worked honestly. The trick is that python only loads *.pth files (which implement namespace packages in python2) from "site" directories and PYTHONPATH doesn't set "site" directories. You can set NIX_PYTHONPATH and the nixpkgs sitecustomize.py will add them to the "site" directories.
