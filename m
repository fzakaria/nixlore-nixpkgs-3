From: "polygon" <polygon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: invalid instruction in libmpir
Date: Wed, 14 Apr 2021 20:51:10 +0000
Message-ID: <58950.c819823418@nixpkgs.nixlore.dev>
In-Reply-To: <58950@nixpkgs.nixlore.dev>
References: <58950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58950#issuecomment-819823418
X-GitHub-Login: polygon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Stumpled upon a similar issue when running gqrx. Got an illegal instruction in hpigm1ssgaq6dwa68y13jm8bivzlcr04-mpir-3.0.0 which was loaded from the binary store:
```0x00007ffff390495b __gmp_extract_double+155 shrx   %rcx,%rax,%rcx```
SHRX is only supported since Haswell, but the CPU in this machine is older. I rebuilt mpir with
```
nix-store --delete /nix/store/hpigm1ssgaq6dwa68y13jm8bivzlcr04-mpir-3.0.0
nix-build '<nixpkgs>' -A mpir --option binary-caches ''
```
Now the program works. Is this a bug in the build or is this processor (i5-2520M) not supported?
