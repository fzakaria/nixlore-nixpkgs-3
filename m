From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: faust2 won't build anymore
Date: Tue, 08 Mar 2016 22:50:24 +0000
Message-ID: <12749.c194004552@nixpkgs.nixlore.dev>
In-Reply-To: <12749@nixpkgs.nixlore.dev>
References: <12749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12749#issuecomment-194004552
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the problem is that the makefile passes `-D$(llvm-config --version)` to gcc, which ends up being an invalid macro name (cannot start with a digit), resulting in the `macro names must be identifiers` error.Patching out `-D$(LLVM_VERSION)` from `Makefile.unix` makes the problem go away.

Beyond that hurdle is another issue with undefined references. There are some conditonals in a header file that depend on macro symbols that are never defined, resulting in undefined reference errors; I manually patched the makefile to pass these as appropriate for the detected llvm version. Feels like a terrible hack, but it fixes the build (on my system, anyway).

Does this sound crazy or should I create a PR for this?
