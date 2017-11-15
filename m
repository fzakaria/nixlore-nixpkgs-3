From: "siriobalmelli" <siriobalmelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clang: wrong asan dlib reference on darwin
Date: Wed, 15 Nov 2017 05:16:22 +0000
Message-ID: <29611.c344488337@nixpkgs.nixlore.dev>
In-Reply-To: <29611@nixpkgs.nixlore.dev>
References: <29611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29611#issuecomment-344488337
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same issue confirmed here.

- System:
macOS 10.11.6

- Nix version:
nix-env (Nix) 1.11.15

- Nixpkgs version:
18.03pre120393.eac38d0b1e

To fix:

```bash
base=/nix/store/7myskw4bsjran9948b3hprlngima553r-llvm-4.0.1/lib
sudo ln -s $base/clang/4.0.1/lib/darwin/libclang_rt.*.dylib $base/
```
