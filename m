From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lm-math font packaged 4 times
Date: Tue, 07 Jan 2020 01:47:36 +0000
Message-ID: <76923.c571395569@nixpkgs.nixlore.dev>
In-Reply-To: <76923@nixpkgs.nixlore.dev>
References: <76923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76923#issuecomment-571395569
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* `latinmodern-math` [pkgs/data/fonts/lm-math/default.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/data/fonts/lm-math/default.nix) – has meta, unpacks only the needed files
* `lmmath` [pkgs/data/fonts/lmodern/lmmath.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/data/fonts/lmodern/lmmath.nix) – resides in the same directory with `lmodern`, tries to provide texmf

So, perhaps, we should keep the implementation of `latinmodern-math` under the name `lmmath` and make `latinmodern-math` an alias. The satysfi needs to be fixed to use existing packages (also implements a duplicate of `lmodern`).
