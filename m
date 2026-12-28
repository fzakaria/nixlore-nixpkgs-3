From: "kfiz" <kfiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: dovecot on aarch64-darwin, clang 23.1.7 hangs compiling src/lib-json/test-json-generator.c
Date: Mon, 28 Dec 2026 15:42:58 +0000
Message-ID: <608299.c8155593115@nixpkgs.nixlore.dev>
In-Reply-To: <608299@nixpkgs.nixlore.dev>
References: <608299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/608299#issuecomment-8155593115
X-GitHub-Login: kfiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Clang 24 has the same problem. There is no `llvmPackages_24`, so I tested the LLVM commit that `llvmPackages_git` uses (24.0.0-unstable-2026-12-06), compiling only the preprocessed `test-json-generator.c`:

- clang 21.1.8 and 22.1.8, `-O2`: about 1 s
- clang 23.1.7, `-O2`: stopped after 10 min
- clang 24, `-O2`: stopped after 10 min
- clang 23 and 24, `-O1` or `-O2 -mllvm -disable-lsr`: about 1 s

With clang 23, the time is spent in ScalarEvolution, called from `CanonicalizeFreezeInLoops`, on `test_json_generate_buffer`. It looks like a severe compile-time blowup rather than an infinite loop: `llc -O2` on that function alone takes 98 s with LLVM 23 and 43 s with 24. It may be related to https://github.com/llvm/llvm-project/issues/233187, but I haven't confirmed that.

`llvmPackages_git` itself doesn't build on aarch64-darwin: `llvm-tblgen` fails to configure with `Could not find Xcode_Iconv_LIBRARY`, because `llvm-strings` only looks for iconv inside the Apple SDK. I used a reduced clang build with that variable set by hand.
