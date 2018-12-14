From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pagmo2, pythonPackages.pygmo fixes
Date: Fri, 14 Dec 2018 17:32:43 +0000
Message-ID: <51959.c447395839@nixpkgs.nixlore.dev>
In-Reply-To: <51959@nixpkgs.nixlore.dev>
References: <51959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51959#issuecomment-447395839
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just because this might be of interest to some:
```
$ nix why-depends -f . python3.pkgs.pygmo pagmo2
/nix/store/j2k5f520hj79njqp1kb6fxhnqxx2kjsz-python3.7-pygmo-2.9
╚═══lib/python3.7/site-packages/pygmo/core.so: …volume objects......./nix/store/asyfspmrvghxq5v0fyzw2f2r4yzjbv89-pagmo2-2.9/include/pagmo/popula…
    => /nix/store/asyfspmrvghxq5v0fyzw2f2r4yzjbv89-pagmo2-2.9
$ nix why-depends -f . python3.pkgs.pygmo python3.pkgs.pygmo.src
'python3.pkgs.pygmo' does not depend on 'python3.pkgs.pygmo.src'
```
This is exactly what we expect as the relevant output of `pagmo2WithPython` is copied to `pygmo`'s output.
