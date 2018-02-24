From: "timsears" <timsears@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fail to build scikit-learn. tests fail.
Date: Sat, 24 Feb 2018 22:49:21 +0000
Message-ID: <35436.c368266502@nixpkgs.nixlore.dev>
In-Reply-To: <35436@nixpkgs.nixlore.dev>
References: <35436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35436#issuecomment-368266502
X-GitHub-Login: timsears
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rvl Thanks for the tip. That produces a different error so I can't supply an empty `checkPhase`. However I noticed that the darwin version skips the tests with this so I will hack that string to make the skipping non-optional.

~~~
# Disable doctests on OSX: https://github.com/scikit-learn/scikit-learn/issues/10213
  checkPhase = ''
    HOME=$TMPDIR OMP_NUM_THREADS=1 nosetests ${stdenv.lib.optionalString stdenv.isDarwin "--doctest-options=+SKIP"} $out/${python.sitePackages}/sklearn/
  '';
~~~
