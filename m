From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darwin: openblass 0.2.14 -> 0.2.15 broke build on darwin
Date: Sat, 07 Nov 2015 18:21:16 +0000
Message-ID: <10866.c154733769@nixpkgs.nixlore.dev>
In-Reply-To: <10866@nixpkgs.nixlore.dev>
References: <10866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10866#issuecomment-154733769
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@datakurre It's better to make a separate expression for the older version, e.g. `pkgs/development/libraries/science/math/openblas/0.2.14.nix`, and put the conditional in `all-packages.nix`.

Can we hold off on that for the moment? I think I fixed the problem in [this branch](https://github.com/ttuegel/nixpkgs/tree/openblas). I don't have a Darwin machine; could you test the build for me?
