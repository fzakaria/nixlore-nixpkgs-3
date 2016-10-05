From: "stapelberg" <stapelberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clang is slow on NixOS
Date: Wed, 05 Oct 2016 16:34:16 +0000
Message-ID: <19195.c251727884@nixpkgs.nixlore.dev>
In-Reply-To: <19195@nixpkgs.nixlore.dev>
References: <19195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19195#issuecomment-251727884
X-GitHub-Login: stapelberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> wow, 0.5s is a really long time. Are you seeing the same time when just doing 'clang -v' (not compiling anything)?

See below:

```
[nix-shell:/tmp]$ time clang -o conftest conftest.c

real    0m0.626s
user    0m0.592s
sys 0m0.022s

[nix-shell:/tmp]$ time clang -v
clang version 3.7.1 (tags/RELEASE_371/final)
Target: x86_64-unknown-linux-gnu
Thread model: posix
Found candidate GCC installation: /nix/store/hxj3mhv9cwnapzay50dwin8p05s0k89a-gcc-5.4.0/lib/gcc/x86_64-unknown-linux-gnu/5.4.0
Found candidate GCC installation: /nix/store/hxj3mhv9cwnapzay50dwin8p05s0k89a-gcc-5.4.0/lib64/gcc/x86_64-unknown-linux-gnu/5.4.0
Selected GCC installation: /nix/store/hxj3mhv9cwnapzay50dwin8p05s0k89a-gcc-5.4.0/lib64/gcc/x86_64-unknown-linux-gnu/5.4.0
Candidate multilib: .;@m64
Selected multilib: .;@m64

real    0m0.249s
user    0m0.231s
sys 0m0.015s
```
