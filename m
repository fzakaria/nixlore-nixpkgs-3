From: "alexshpilkin" <alexshpilkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clang multilib? "clang -m32" on 64bit NixOS?
Date: Thu, 13 Apr 2023 11:59:55 +0000
Message-ID: <24136.c1506843060@nixpkgs.nixlore.dev>
In-Reply-To: <24136@nixpkgs.nixlore.dev>
References: <24136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24136#issuecomment-1506843060
X-GitHub-Login: alexshpilkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given that `clang_multi` from the linked PR has been merged in 2017 and remains unbroken, I believe this can be closed. (If you want a Clang with more general cross bits working, which I think you currently can’t get, this should probably be a separate issue.)

@attila-lendvai, if you still care about this, and everybody else who hits this issue: to get an x86 Clang with both `clang -m32` and `clang -m64` functional, use the `clang_multi` package, obtained through `nix-shell -p clang_multi`, `nix shell nixpkgs#clang_multi`, or in any of the other usual ways; for your `mkDerivation` and `mkShell.override` needs there also is `clangMultiStdenv`. Alternatively, in `pkgsi686Linux.clang` you will find a Clang targeting 32-bit x86 only.
