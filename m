From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gdb: Needs codesigning to work on darwin, which clashes with immutability
Date: Mon, 01 Aug 2016 19:50:04 +0000
Message-ID: <17406.c236687211@nixpkgs.nixlore.dev>
In-Reply-To: <17406@nixpkgs.nixlore.dev>
References: <17406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17406#issuecomment-236687211
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running gdb using sudo works. However this causes some `*.pyc` files to be created in the store at: `/nix/store/xkn2ixgxs8wlh2269zmwdddjzwcs34kh-gdb-7.11.1/share/gdb/python/`.

```
path ‘/nix/store/xkn2ixgxs8wlh2269zmwdddjzwcs34kh-gdb-7.11.1’ was modified!
expected hash ‘1aea37c1c71c56b7f933faec2313610e3709b897a4c47d7fd85fc1c46898c369’,
got ‘54d8351821489fa20d8a6120d006b6a3cc5f0bdf5250232361f6c68f2ca9bcb0
```
