From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: provide hasCxxDistutils attribute for pythonPackages.numpy
Date: Tue, 23 Apr 2019 22:21:18 +0000
Message-ID: <59811.c485996150@nixpkgs.nixlore.dev>
In-Reply-To: <59811@nixpkgs.nixlore.dev>
References: <59811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59811#issuecomment-485996150
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How come it did not break the build, and in what way is it then still useful?

Probably because the `pythonPackages.cython ` tests were disabled at some point
https://github.com/NixOS/nixpkgs/blob/8c881a1bb56926f2aaf2d413c93be9b821e40534/pkgs/development/python-modules/Cython/default.nix#L55-L57
Though the test was disabled (bca81442744ddf18b5721a397a29ea1146d74fd2) before the patch was taken out (efbe87f3ef769aac5e95512609b4759a43109307)
This should be useful for the original purpose of fixing compilation of the C++ code for modules that use numpy.distutils. I don't expect that there are too many such instances. It might be still useful for `pythonPackages.cython` tests and maybe for building `pythonPackages.xgboost` on macOS, but I did not check that extensively.
