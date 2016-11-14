From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Document what .cc means
Date: Mon, 14 Nov 2016 16:56:11 +0000
Message-ID: <20270.c260392838@nixpkgs.nixlore.dev>
In-Reply-To: <20270@nixpkgs.nixlore.dev>
References: <20270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20270#issuecomment-260392838
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> .cc means a C/C++ compiler with a command-line syntax compatible with GCC

@edolstra you mean "C/C++/Fortran compiler", or really "any compiler with command-line syntax like GCC? Otherwise `gfortran.cc` would not make sense, would it?

> I see no reason why it should be necessary to add the compiler to the buildInputs

@peti there might be other things at work, e.g. that I didn't depend on glibc but adding `gcc5` somehow exposed it, e.g. via `propagatedBuildInputs` or similar? I'm not sure.

Does it make sense that I should depend on `gcc5.cc` to get `libstdc++.so`, or is there a better way to achieve that?
