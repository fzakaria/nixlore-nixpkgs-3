From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to install and use run-clang-tidy.py?
Date: Sat, 06 Jan 2018 16:37:32 +0000
Message-ID: <33386.c355758495@nixpkgs.nixlore.dev>
In-Reply-To: <33386@nixpkgs.nixlore.dev>
References: <33386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33386#issuecomment-355758495
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Outputs are simply attributes of the derivation. Note, however, that we wrap `clang` but the wrapped derivation does not have the `python` output. Therefore, we need `clang-unwrapped`. To build the output:
```
$ nix-build -A llvmPackages.clang-unwrapped.python
```
