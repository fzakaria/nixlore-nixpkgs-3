From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reattach-to-user-namespace: 2.6 -> 2.7
Date: Fri, 12 Oct 2018 19:27:35 +0000
Message-ID: <48283.c429436143@nixpkgs.nixlore.dev>
In-Reply-To: <48283@nixpkgs.nixlore.dev>
References: <48283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48283#issuecomment-429436143
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48283&attempt_id=b5e047d6-063e-4d32-b15e-d297ccaccda3)

Attempted: reattach-to-user-namespace

Partial log (click to expand)
```
clang -Wall -Wextra -ansi -pedantic -std=c99 -arch x86_64 -mmacosx-version-min=10.5   -c -o move_to_user_namespace.o move_to_user_namespace.c
clang -arch x86_64  test.o msg.o move_to_user_namespace.o   -o test
clang -Wall -Wextra -ansi -pedantic -std=c99 -arch x86_64 -mmacosx-version-min=10.5   -c -o reattach-to-user-namespace.o reattach-to-user-namespace.c
clang -arch x86_64  reattach-to-user-namespace.o msg.o move_to_user_namespace.o   -o reattach-to-user-namespace
installing
post-installation fixup
strip is /nix/store/9xjkb4xz0b5lmizij9ppxy7lkxdxhx6b-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/0w5bsx2ndnjd8x4khj63qamnb9s5i497-reattach-to-user-namespace-2.7/bin
patching script interpreter paths in /nix/store/0w5bsx2ndnjd8x4khj63qamnb9s5i497-reattach-to-user-namespace-2.7
/nix/store/0w5bsx2ndnjd8x4khj63qamnb9s5i497-reattach-to-user-namespace-2.7
```
