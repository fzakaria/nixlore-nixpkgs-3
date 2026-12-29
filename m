From: "kfiz" <kfiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: dovecot on aarch64-darwin, clang 23.1.7 hangs compiling src/lib-json/test-json-generator.c
Date: Tue, 29 Dec 2026 11:20:00 +0000
Message-ID: <608299.c8183751204@nixpkgs.nixlore.dev>
In-Reply-To: <608299@nixpkgs.nixlore.dev>
References: <608299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/608299#issuecomment-8183751204
X-GitHub-Login: kfiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is already reported upstream as https://github.com/llvm/llvm-project/issues/221391: same dovecot file, same hang, bisected there to LLVM 23 enabling DFAJumpThreading by default. That report is for x86_64 Linux, so the bug is not specific to Darwin.

I confirmed the flag from that issue with nixpkgs' clang 23.1.7 on aarch64-darwin, compiling only the preprocessed `test-json-generator.c`:

- `-O2`: still running when stopped after 45 s (10 min in my earlier test)
- `-O2 -mllvm -enable-dfa-jump-thread=false`: 0.5 s

The proposed fix is https://github.com/llvm/llvm-project/pull/225000, which is still open. Its author reports that the dovecot file compiles in 0.48 s with it; I haven't tested the patch myself.

So #221391 is the matching issue, rather than llvm/llvm-project#233187, which I mentioned above.
