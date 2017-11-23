From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/48] Reintroducing mkRustCrate
Date: Thu, 23 Nov 2017 18:42:50 +0000
Message-ID: <31150.c346681420@nixpkgs.nixlore.dev>
In-Reply-To: <31150@nixpkgs.nixlore.dev>
References: <31150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31150#issuecomment-346681420
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some reason the compiler wrapper for clang on macOS does not find the sqlite library directory.
The following works on linux for me:

```console
$ nix-shell -p sqlite
$ echo $NIX_LDFLAGS
-rpath /nix/store/px2cl99pw531nh67fjr4jpm27kkv0cr2-shell/lib64 -rpath /nix/store/px2cl99pw531nh67fjr4jpm27kkv0cr2-shell/lib -L/nix/store/9c0dxmn0ch9hbac2il4jk0g0hf2bg4h2-sqlite-3.21.0-dev/lib -L/nix/store/z90s4radpf90mdmmaw9ld33rs371rdgf-sqlite-3.21.0/lib
$ echo 'int main() {}' >main.c
$ cc -lsqlite3 main.c -o main
$ ./main
```
