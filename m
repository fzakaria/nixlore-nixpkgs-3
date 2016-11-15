From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Document what .cc means
Date: Tue, 15 Nov 2016 09:53:33 +0000
Message-ID: <20270.c260596576@nixpkgs.nixlore.dev>
In-Reply-To: <20270@nixpkgs.nixlore.dev>
References: <20270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20270#issuecomment-260596576
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You cannot count on stdenv providing a Fortran compiler (and indeed it doesn't, AFAIK). However `gfortran` happens to use the same gcc/gcc-wrapper Nix expressions so `gfortran.cc` does mean the unwrapped compiler package.

Actually, the question of what `.cc` means is a bit ambiguous because that name is overloaded. `stdenv.cc` is the wrapped C/C++ compiler of stdenv, while `stdenv.cc.cc` is the unwrapped compiler. It probably would have been better to use different names, but that ship has sailed...
