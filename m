From: "vanzef" <vanzef@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] marisa-python: fix build
Date: Fri, 08 Mar 2019 17:11:24 +0000
Message-ID: <57013.c471003924@nixpkgs.nixlore.dev>
In-Reply-To: <57013@nixpkgs.nixlore.dev>
References: <57013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57013#issuecomment-471003924
X-GitHub-Login: vanzef
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is this package supposed to be compatible with python3?

I guess it isn't since `CObject API` is considered deprecated since Python 3.1 and the only package (AFAIK)  which depends on `pythonPackages.marisa` -- is `libkkc` which uses `python2Packages`.

> Otherwise please use the disable attribute to mark it as broken on python3.

Done.
