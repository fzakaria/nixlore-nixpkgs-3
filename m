From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jsonnet: fix on darwin
Date: Sat, 06 Oct 2018 04:02:32 +0000
Message-ID: <47939.c427543855@nixpkgs.nixlore.dev>
In-Reply-To: <47939@nixpkgs.nixlore.dev>
References: <47939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47939#issuecomment-427543855
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47939&attempt_id=b182c887-4258-4ec5-9b32-735c0b05577c)

Attempted: jsonnet

Partial log (click to expand)
```
clang++ -g -O3 -Wall -Wextra -Woverloaded-virtual -pedantic -std=c++0x -fPIC -Iinclude -Ithird_party/md5  cmd/jsonnet.cpp core/desugarer.o core/formatter.o core/lexer.o core/libjsonnet.o core/parser.o core/pass.o core/static_analysis.o core/string_utils.o core/vm.o third_party/md5/md5.o -o jsonnet
clang++  core/desugarer.o core/formatter.o core/lexer.o core/libjsonnet.o core/parser.o core/pass.o core/static_analysis.o core/string_utils.o core/vm.o third_party/md5/md5.o -shared -o libjsonnet.so
clang++ -c -g -O3 -Wall -Wextra -Woverloaded-virtual -pedantic -std=c++0x -fPIC -Iinclude -Ithird_party/md5 cpp/libjsonnet++.cpp -o cpp/libjsonnet++.o
clang++  core/desugarer.o core/formatter.o core/lexer.o core/libjsonnet.o core/parser.o core/pass.o core/static_analysis.o core/string_utils.o core/vm.o third_party/md5/md5.o cpp/libjsonnet++.o -shared -o libjsonnet++.so
installing
post-installation fixup
strip is /nix/store/9xjkb4xz0b5lmizij9ppxy7lkxdxhx6b-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/338kyv6y6p8bgxmzcjkqav6j0c4ik9lp-jsonnet-0.11.2/lib  /nix/store/338kyv6y6p8bgxmzcjkqav6j0c4ik9lp-jsonnet-0.11.2/bin
patching script interpreter paths in /nix/store/338kyv6y6p8bgxmzcjkqav6j0c4ik9lp-jsonnet-0.11.2
/nix/store/338kyv6y6p8bgxmzcjkqav6j0c4ik9lp-jsonnet-0.11.2
```
