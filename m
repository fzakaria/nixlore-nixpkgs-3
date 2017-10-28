From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] udiskie: build for python 3 by default
Date: Sat, 28 Oct 2017 10:35:28 +0000
Message-ID: <30886.c340175266@nixpkgs.nixlore.dev>
In-Reply-To: <30886@nixpkgs.nixlore.dev>
References: <30886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30886#issuecomment-340175266
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Use Python3 for udiskie, on one hand for using the "better" python version :p, 

If a package works with both 2 and 3, then it should depend on `python`. If it needs a more specific version, e.g. 3.x, then it should depend on `python3`.

> on the other hand, python 2 support will be phased out soon(tm).

We can change to `python3` explicitly as soon as the package is really broken with Python 2.x.

> What is the process to remove a package permanently? The python2Packages.udiskie will not work anymore soon.

As soon as it won't work anymore, we mark the Python module as `disabled = !isPy3k;`.

I am closing this PR because these changes should be done when a new version is introduced that actually requires them.
