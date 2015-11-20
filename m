From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Improve hdf5 options
Date: Fri, 20 Nov 2015 09:27:03 +0000
Message-ID: <10477.c158335139@nixpkgs.nixlore.dev>
In-Reply-To: <10477@nixpkgs.nixlore.dev>
References: <10477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10477#issuecomment-158335139
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently, it tries to build mpi programs with `gcc` instad of `mpicc`.

Adding a `CC=${mpi}/bin/mpicc` to the `configureFlags` seems to do the trick.

Is it OK for you if I add a patch on top of #11153 ?
