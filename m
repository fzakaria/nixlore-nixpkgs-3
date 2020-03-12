From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_zsh-powerlevel10k:_v1.2.0_=E2=86=92_v1.3.0?=
Date: Thu, 12 Mar 2020 01:09:24 +0000
Message-ID: <81934.c597956308@nixpkgs.nixlore.dev>
In-Reply-To: <81934@nixpkgs.nixlore.dev>
References: <81934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81934#issuecomment-597956308
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hrm, `gitAndTools.gitstatus` from the PR built, but it doesn't build on master:

```
/nix/store/m6bb8cbdmb5yirxm8pa9ah9xri4557v7-binutils-2.31.1/bin/ld: /nix/store/sk51zaasw4n8981ia6fyq9304q0pabxh-libgit2-0.99.0/lib/libgit2.a(httpclient.c.o): in function `on_headers_complete':
(.text+0xaf5): undefined reference to `http_should_keep_alive'
/nix/store/m6bb8cbdmb5yirxm8pa9ah9xri4557v7-binutils-2.31.1/bin/ld: (.text+0xd68): undefined reference to `http_parser_pause'
/nix/store/m6bb8cbdmb5yirxm8pa9ah9xri4557v7-binutils-2.31.1/bin/ld: /nix/store/sk51zaasw4n8981ia6fyq9304q0pabxh-libgit2-0.99.0/lib/libgit2.a(httpclient.c.o): in function `git_http_client_read_response':
(.text+0x1493): undefined reference to `http_parser_execute'
/nix/store/m6bb8cbdmb5yirxm8pa9ah9xri4557v7-binutils-2.31.1/bin/ld: (.text+0x15e6): undefined reference to `http_parser_pause'
/nix/store/m6bb8cbdmb5yirxm8pa9ah9xri4557v7-binutils-2.31.1/bin/ld: (.text+0x1651): undefined reference to `http_parser_execute'
/nix/store/m6bb8cbdmb5yirxm8pa9ah9xri4557v7-binutils-2.31.1/bin/ld: (.text+0x179a): undefined reference to `http_errno_description'
/nix/store/m6bb8cbdmb5yirxm8pa9ah9xri4557v7-binutils-2.31.1/bin/ld: (.text+0x1814): undefined reference to `http_errno_description'
/nix/store/m6bb8cbdmb5yirxm8pa9ah9xri4557v7-binutils-2.31.1/bin/ld: /nix/store/sk51zaasw4n8981ia6fyq9304q0pabxh-libgit2-0.99.0/lib/libgit2.a(httpclient.c.o): in function `git_http_client_read_body':
(.text+0x194b): undefined reference to `http_parser_execute'
/nix/store/m6bb8cbdmb5yirxm8pa9ah9xri4557v7-binutils-2.31.1/bin/ld: (.text+0x1ace): undefined reference to `http_parser_pause'
/nix/store/m6bb8cbdmb5yirxm8pa9ah9xri4557v7-binutils-2.31.1/bin/ld: (.text+0x1b39): undefined reference to `http_parser_execute'
/nix/store/m6bb8cbdmb5yirxm8pa9ah9xri4557v7-binutils-2.31.1/bin/ld: (.text+0x1b71): undefined reference to `http_errno_description'
/nix/store/m6bb8cbdmb5yirxm8pa9ah9xri4557v7-binutils-2.31.1/bin/ld: (.text+0x1bcf): undefined reference to `http_errno_description'
/nix/store/m6bb8cbdmb5yirxm8pa9ah9xri4557v7-binutils-2.31.1/bin/ld: /nix/store/sk51zaasw4n8981ia6fyq9304q0pabxh-libgit2-0.99.0/lib/libgit2.a(httpclient.c.o): in function `git_http_client_skip_body':
(.text+0x1d13): undefined reference to `http_parser_execute'
/nix/store/m6bb8cbdmb5yirxm8pa9ah9xri4557v7-binutils-2.31.1/bin/ld: (.text+0x1eb6): undefined reference to `http_parser_pause'
/nix/store/m6bb8cbdmb5yirxm8pa9ah9xri4557v7-binutils-2.31.1/bin/ld: (.text+0x1f21): undefined reference to `http_parser_execute'
/nix/store/m6bb8cbdmb5yirxm8pa9ah9xri4557v7-binutils-2.31.1/bin/ld: (.text+0x1fa4): undefined reference to `http_errno_description'
/nix/store/m6bb8cbdmb5yirxm8pa9ah9xri4557v7-binutils-2.31.1/bin/ld: (.text+0x1fe9): undefined reference to `http_errno_description'
/nix/store/m6bb8cbdmb5yirxm8pa9ah9xri4557v7-binutils-2.31.1/bin/ld: /nix/store/sk51zaasw4n8981ia6fyq9304q0pabxh-libgit2-0.99.0/lib/libgit2.a(httpclient.c.o): in function `git_http_client_send_request':
(.text+0x22fc): undefined reference to `http_parser_init'
/nix/store/m6bb8cbdmb5yirxm8pa9ah9xri4557v7-binutils-2.31.1/bin/ld: (.text+0x2b9f): undefined reference to `http_parser_execute'
/nix/store/m6bb8cbdmb5yirxm8pa9ah9xri4557v7-binutils-2.31.1/bin/ld: (.text+0x2cf9): undefined reference to `http_parser_init'
/nix/store/m6bb8cbdmb5yirxm8pa9ah9xri4557v7-binutils-2.31.1/bin/ld: (.text+0x2fdc): undefined reference to `http_parser_init'
/nix/store/m6bb8cbdmb5yirxm8pa9ah9xri4557v7-binutils-2.31.1/bin/ld: (.text+0x30d6): undefined reference to `http_parser_pause'
/nix/store/m6bb8cbdmb5yirxm8pa9ah9xri4557v7-binutils-2.31.1/bin/ld: (.text+0x3158): undefined reference to `http_parser_execute'
/nix/store/m6bb8cbdmb5yirxm8pa9ah9xri4557v7-binutils-2.31.1/bin/ld: (.text+0x31b1): undefined reference to `http_errno_description'
/nix/store/m6bb8cbdmb5yirxm8pa9ah9xri4557v7-binutils-2.31.1/bin/ld: (.text+0x3245): undefined reference to `http_errno_description'
/nix/store/m6bb8cbdmb5yirxm8pa9ah9xri4557v7-binutils-2.31.1/bin/ld: /nix/store/sk51zaasw4n8981ia6fyq9304q0pabxh-libgit2-0.99.0/lib/libgit2.a(net.c.o): in function `git_net_url_parse':
(.text+0xc0): undefined reference to `http_parser_parse_url'
collect2: error: ld returned 1 exit status
make: *** [Makefile:17: usrbin/gitstatusd] Error 1
builder for '/nix/store/ii0xnca2p9pdy1sspwyxjjyvmgays2qh-gitstatus-unstable-2020-03-06.drv' failed with exit code 2
```


Might have been introduced by the (fairly big version bump of libgit from 0.28.4 to 0.99.0 in https://github.com/NixOS/nixpkgs/pull/81496.

(note the `cmakeFlags` `"-DUSE_HTTP_PARSER=system"` addition)
