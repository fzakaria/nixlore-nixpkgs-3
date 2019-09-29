From: "laikq" <laikq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] friture: init at 0.36
Date: Sun, 29 Sep 2019 12:51:17 +0000
Message-ID: <69864.c536297330@nixpkgs.nixlore.dev>
In-Reply-To: <69864@nixpkgs.nixlore.dev>
References: <69864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69864#issuecomment-536297330
X-GitHub-Login: laikq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently, when I try to build the package with `python3Packages`, a unittest fails that is trying to run `friture/filter_design.py`. This module tries to `from scipy.misc import factorial`, and this import fails. `factorial` has been moved from `scipy.misc` to `scipy.special` in version 1.3.0, and was [deprecated since version 1.0.0](https://docs.scipy.org/doc/scipy-1.2.1/reference/generated/scipy.misc.factorial.html#scipy.misc.factorial). It seems like `python3Packages` uses Python 3.7, which requires SciPy 1.3.0. Using `python35Packages` fixes this problem for now.

edit: It seems that it's actually not a problem of `python3Packages` vs `python35Packages` but `nixos-19.03` vs `nixos-unstable`. I don't know why exactly, but after trying `python3Packages` the `python35Packages` version also does not build for me, with the same error. I think because it's not the nixpkgs-style to maintain several (deprecated) versions of SciPy, I could try to create a patch that makes it work.
