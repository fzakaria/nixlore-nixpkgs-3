From: "juliendehos" <juliendehos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] armadillo: Correct dependencies
Date: Tue, 19 Jul 2016 07:49:05 +0000
Message-ID: <17076.c233556700@nixpkgs.nixlore.dev>
In-Reply-To: <17076@nixpkgs.nixlore.dev>
References: <17076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17076#issuecomment-233556700
X-GitHub-Login: juliendehos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@knedlsepp Thanks for your PR. I'm not an expert in armadillo nor in packaging so you may add yourself as the maintainer of this package.

I tried your commit on nixos. It compiles after removing the line "cmakeFlags = [ "-DDETECT_HDF5=ON" ];". I think this flags is not required on nixos; HDF5 can be used in user code by defining ARMA_USE_HDF5 (http://arma.sourceforge.net/docs.html#config_hpp).

I didn't have the openblas problem on my machine.
