From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Stripping in multiple-output derivations
Date: Mon, 13 May 2013 15:04:25 +0000
Message-ID: <529.c17817512@nixpkgs.nixlore.dev>
In-Reply-To: <529@nixpkgs.nixlore.dev>
References: <529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/529#issuecomment-17817512
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Redirection to /dev/null could hide other errors, e.g. I was now also solving the problem that if I extend RPATH by patchelf, then strip fails on it. Switching the order seems to work.

```
$ strip -S /nix/store/bbiqjjbl3q04by1jzj7blpssq90gnbl0-mesa-noglu-9.1.1-drivers/lib/egl/egl_gallium.so -o ./egl_gallium.so
BFD: ./egl_gallium.so: Not enough room for program headers, try linking with -N
strip:./egl_gallium.so[.hash]: Bad value
BFD: ./egl_gallium.so: Not enough room for program headers, try linking with -N
strip:./egl_gallium.so: Bad value
```

@edolstra: is this behavior normal?
