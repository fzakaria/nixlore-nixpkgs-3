From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kcgi: 0.10.5 -> 0.10.6
Date: Tue, 19 Jun 2018 18:11:32 +0000
Message-ID: <42251.c398493893@nixpkgs.nixlore.dev>
In-Reply-To: <42251@nixpkgs.nixlore.dev>
References: <42251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42251#issuecomment-398493893
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42251&attempt_id=7cca4106-02f0-4e4d-a369-a6570b760aaf)

Attempted: kcgi

Partial log (click to expand)
```
  SC_ALLOW(select),
  ^~~~~~~~
sandbox-seccomp-filter.c:174:2: warning: missing initializer for field 'k' of 'const struct sock_filter' [-Wmissing-field-initializers]
In file included from sandbox-seccomp-filter.c:46:0:
/nix/store/csqjc2aycrin72amhc1xn49wwmcijddc-glibc-2.27-dev/include/linux/filter.h:28:8: note: 'k' declared here
  __u32 k;      /* Generic multiuse field */
        ^
make: *** [<builtin>: sandbox-seccomp-filter.o] Error 1
builder for '/nix/store/jhpw0i5adqkdwmjv6sfr8qca4lqgq1pr-kcgi-0.10.6.drv' failed with exit code 2
error: build of '/nix/store/jhpw0i5adqkdwmjv6sfr8qca4lqgq1pr-kcgi-0.10.6.drv' failed
```
