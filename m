From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make mkDerivation lazier
Date: Thu, 21 Jul 2016 23:51:22 +0000
Message-ID: <11094.c234417962@nixpkgs.nixlore.dev>
In-Reply-To: <11094@nixpkgs.nixlore.dev>
References: <11094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11094#issuecomment-234417962
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This behavior also limits in the following example:
The `openmpi` package has a (in theory optional) dependency on the infiniband library `libibverbs`, which is only supported on linux and freebsd. I would like to build `openmpi` on darwin, so I was trying to change the `openmpi` package to only depend on `libibverbs` if my platform supports it:
[`++ optional (any (x: x == stdenv.system) libibverbs.meta.platforms) libibverbs;`](https://github.com/knedlsepp/nixpkgs/commit/14ad1af207a7acadb7ed3eb027de9d731dc8860d#diff-551877b1e2e1f35a39c35eb0241c085aR30)
This however does not work and thus I will probably have to hard-code it via:
`++ optional (stdenv.isLinux || stdenv.isFreeBSD) libibverbs;`
