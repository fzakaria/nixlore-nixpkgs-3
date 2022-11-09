From: "James-E-A" <James-E-A@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: invalid instruction in libmpir
Date: Wed, 09 Nov 2022 00:30:23 +0000
Message-ID: <58950.c1308026352@nixpkgs.nixlore.dev>
In-Reply-To: <58950@nixpkgs.nixlore.dev>
References: <58950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58950#issuecomment-1308026352
X-GitHub-Login: James-E-A
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[This issue](https://groups.google.com/g/spdz/c/mGrnsrSEcF8) is still present on the `h63jkgqsz2qg4gjs04d5x8py6pv4c1zg-mpir-3.0.0` binary (it tries to call `vpxor` even on the Intel i7-920 CPU, which doesn't support it), running across it with SCALE-MAMBA's executables.

    Program received signal SIGILL, Illegal instruction.
    0x0000000000420c21 in _GLOBAL__sub_I_RunTime.cpp ()

I'm having [a bit of trouble](https://www.reddit.com/r/Nix/comments/yq24wd/rebuild_single_nixpkg_for_nixshell/) getting the posted workaround to work in practice. Does anyone have an updated fix?
