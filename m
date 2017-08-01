From: "ThomasMader" <ThomasMader@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Updating, fixing and improving dmd
Date: Tue, 01 Aug 2017 17:31:47 +0000
Message-ID: <27743.c319440738@nixpkgs.nixlore.dev>
In-Reply-To: <27743@nixpkgs.nixlore.dev>
References: <27743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27743#issuecomment-319440738
X-GitHub-Login: ThomasMader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-shell . -A gcc5` fails with the same error as on the CI server.

nix-shell . -A clang_4
[nix-shell:~/devel/nixpkgs2]$ echo '#include <stdlib.h>' | cc -E -v
clang version 4.0.1 (tags/RELEASE_401/final)
Target: x86_64-apple-darwin15.6.0
Thread model: posix
InstalledDir: /nix/store/bcdqax78hm8xpcbh8rilx130qrk0x91a-clang-4.0.1/bin
clang-4.0: warning: argument unused during compilation: '-idirafter /nix/store/mr8bhbnyjph6lrmak0i1bq56pyv5vg7w-Libsystem-osx-10.11.6/include' [-Wunused-command-line-argument]
clang-4.0: warning: argument unused during compilation: '-idirafter /nix/store/bcdqax78hm8xpcbh8rilx130qrk0x91a-clang-4.0.1/lib/gcc/*/*/include-fixed' [-Wunused-command-line-argument]
clang-4.0: warning: argument unused during compilation: '-F/nix/store/szvfr1ygyj7vdm9zcxizki4g3qq28xzw-CF-osx-10.10.5/Library/Frameworks' [-Wunused-command-line-argument]
clang-4.0: warning: argument unused during compilation: '-isystem /nix/store/basva09sb917d741gdn89sxljyvs0h8n-libc++-4.0.1/include' [-Wunused-command-line-argument]
clang-4.0: warning: argument unused during compilation: '-O2' [-Wunused-command-line-argument]
clang-4.0: warning: argument unused during compilation: '-D _FORTIFY_SOURCE=2' [-Wunused-command-line-argument]
clang-4.0: warning: argument unused during compilation: '-fstack-protector-strong' [-Wunused-command-line-argument]
clang-4.0: warning: argument unused during compilation: '--param ssp-buffer-size=4' [-Wunused-command-line-argument]
clang-4.0: warning: argument unused during compilation: '-fPIC' [-Wunused-command-line-argument]
clang-4.0: warning: argument unused during compilation: '-fno-strict-overflow' [-Wunused-command-line-argument]
clang-4.0: warning: argument unused during compilation: '-Wformat' [-Wunused-command-line-argument]
clang-4.0: warning: argument unused during compilation: '-Wformat-security' [-Wunused-command-line-argument]
clang-4.0: warning: argument unused during compilation: '-Werror=format-security' [-Wunused-command-line-argument]
