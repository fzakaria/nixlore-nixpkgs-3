From: "qknight" <qknight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emscripten
Date: Tue, 24 May 2016 16:52:28 +0000
Message-ID: <15636.c221334581@nixpkgs.nixlore.dev>
In-Reply-To: <15636@nixpkgs.nixlore.dev>
References: <15636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15636#issuecomment-221334581
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer i've tried **CONFIGURE_CC=`which gcc`** but this needs more experiments.

back on ubuntu with **emscripten-1.36.4** i see that **/usr/bin/ld** from **binutils** is used:

`[pid 13245] execve("/usr/bin/ld", ["/usr/bin/ld", "-z", "relro", "--hash-style=gnu", "--build-id", "--eh-frame-hdr", "-m", "elf_x86_64", "-dynamic-linker", "/lib64/ld-linux-x86-64.so.2", "-o", "conftest", "/usr/lib/gcc/x86_64-linux-gnu/5.2.1/../../../x86_64-linux-gnu/crt1.o", "/usr/lib/gcc/x86_64-linux-gnu/5.2.1/../../../x86_64-linux-gnu/crti.o", "/usr/lib/gcc/x86_64-linux-gnu/5.2.1/crtbegin.o", "-L/usr/lib/gcc/x86_64-linux-gnu/5.2.1", "-L/usr/lib/gcc/x86_64-linux-gnu/5.2.1/../../../x86_64-linux-gnu", "-L/lib/x86_64-linux-gnu", "-L/lib/../lib64", "-L/usr/lib/x86_64-linux-gnu", "-L/usr/lib/gcc/x86_64-linux-gnu/5.2.1/../../..", "-L/home/joachim/Downloads/emsdk_portable/clang/fastcomp/build_master_64/bin/../lib", "-L/lib", "-L/usr/lib", "/tmp/conftest-efd354.o", "-lgcc", "--as-needed", "-lgcc_s", "--no-as-needed", "-lc", "-lgcc", "--as-needed", "-lgcc_s", "--no-as-needed", "/usr/lib/gcc/x86_64-linux-gnu/5.2.1/crtend.o", "/usr/lib/gcc/x86_64-linux-gnu/5.2.1/../../../x86_64-linux-gnu/crtn.o"], [/* 92 vars */] <unfinished ...>
`
