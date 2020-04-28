From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] LLVM: mark as big-parallel
Date: Tue, 28 Apr 2020 20:45:15 +0000
Message-ID: <86063.c620844983@nixpkgs.nixlore.dev>
In-Reply-To: <86063@nixpkgs.nixlore.dev>
References: <86063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86063#issuecomment-620844983
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

unfortunately, these are all broken currently

```
[13:44:06] jon@nixos ~/projects/nixpkgs (staging)
$ nix build -f . llvm_{6,7,8,9,10} --keep-going
builder for '/nix/store/ajqw5mrccbf26axn1mcp39l8lmvxgx93-libbfd-2.34.drv' failed with exit code 1; last 10 log lines:
  patching file bfd/configure.ac
  Hunk #1 FAILED at 241.
  1 out of 1 hunk FAILED -- saving rejects to file bfd/configure.ac.rej
  patching file opcodes/Makefile.am
  Hunk #1 succeeded at 51 (offset -1 lines).
  Hunk #2 succeeded at 301 (offset -2 lines).
  Hunk #3 succeeded at 322 (offset -2 lines).
  patching file opcodes/configure.ac
  Hunk #1 succeeded at 86 (offset -3 lines).
  Hunk #2 succeeded at 138 (offset 3 lines).
cannot build derivation '/nix/store/fspqc2gbf618gqaqsfllysh0kkdjxcrg-llvm-10.0.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/2rd1i67dwg5v380yg8c58y7g44lns19c-llvm-6.0.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/qvhcq0v99cgjxjq6788ydps3d9gv6lfc-llvm-7.1.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/5w107rwvi902r1jsbff4b91rh96bzxpa-llvm-8.0.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/jrwd4z8csc2l70fw92rd374q1vgnfv15-llvm-9.0.1.drv': 1 dependencies couldn't be built
[0 built (1 failed)]
error: build of '/nix/store/2rd1i67dwg5v380yg8c58y7g44lns19c-llvm-6.0.1.drv', '/nix/store/5w107rwvi902r1jsbff4b91rh96bzxpa-llvm-8.0.1.drv', '/nix/store/fspqc2gbf618gqaqsfllysh0kkdjxcrg-llvm-10.0.0.drv', '/nix/store/jrwd4z8csc2l70fw92rd374q1vgnfv15-llvm-9.0.1.drv', '/nix/store/qvhcq0v99cgjxjq6788ydps3d9gv6lfc-llvm-7.1.0.drv' failed
```
EDIT: fixed by: https://github.com/NixOS/nixpkgs/pull/86260
