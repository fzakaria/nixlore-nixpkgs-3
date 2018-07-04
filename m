From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kcgi: 0.10.6 -> 0.10.7
Date: Wed, 04 Jul 2018 06:50:16 +0000
Message-ID: <43000.c402381001@nixpkgs.nixlore.dev>
In-Reply-To: <43000@nixpkgs.nixlore.dev>
References: <43000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43000#issuecomment-402381001
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43000&attempt_id=0d0f3aac-1c74-4e4f-8cd6-d1c3f1255b77)

Attempted: kcgi

Partial log (click to expand)
```
  SC_ALLOW(select),
  ^~~~~~~~
sandbox-seccomp-filter.c:174:2: warning: missing initializer for field 'k' of 'const struct sock_filter' [-Wmissing-field-initializers]
In file included from sandbox-seccomp-filter.c:46:0:
/nix/store/rc89d76g3dbfaa1jrnzlini9j2ny88xv-glibc-2.27-dev/include/linux/filter.h:28:8: note: 'k' declared here
  __u32 k;      /* Generic multiuse field */
        ^
make: *** [<builtin>: sandbox-seccomp-filter.o] Error 1
builder for '/nix/store/f5hbkp2m4qn7pxw9siyp0d3f0bnijp83-kcgi-0.10.7.drv' failed with exit code 2
error: build of '/nix/store/f5hbkp2m4qn7pxw9siyp0d3f0bnijp83-kcgi-0.10.7.drv' failed
```
