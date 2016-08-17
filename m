From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clang 3.8 retains runtime reference on the python that built it
Date: Wed, 17 Aug 2016 22:04:53 +0000
Message-ID: <17789.c240563674@nixpkgs.nixlore.dev>
In-Reply-To: <17789@nixpkgs.nixlore.dev>
References: <17789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17789#issuecomment-240563674
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, they still exist in trunk too (4.0.0).  IMO they're definitely useful, I like the idea of making their inclusion optional.  I'd imagine there are other things you'd want to do for a bootstrap build ( so maybe they can be grouped under this flag?

Other things that I can think of are mostly LLVM-related:
- "-DLLVM_TARGETS_TO_BUILD=host"
- "-DCOMPILER_RT_BUILD_SANITIZERS=OFF"
- "-DCOMPILER_RT_BUILD_XRAY=OFF"
- "-DLLVM_ENABLE_BACKTRACES=OFF"
- "-DLLVM_ENABLE_TERMINFO=OFF"
- "-DLLVM_ENABLE_THREADS=OFF"

(etc.)

These are all useful things but since the first thing you do with a bootstrap set of tools is build a new compiler, there's no reason to include things like support for sanitizers :).

(I don't have a darwin machine but I'm interesting in an llvm-only bootstrap so this is related to my interests/work :grin:)
