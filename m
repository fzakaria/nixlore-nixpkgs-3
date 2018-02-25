From: "vitiral" <vitiral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nix Pill 8.1 fails with "ar: Command not found"
Date: Sun, 25 Feb 2018 19:22:20 +0000
Message-ID: <35572.c368336581@nixpkgs.nixlore.dev>
In-Reply-To: <35572@nixpkgs.nixlore.dev>
References: <35572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35572#issuecomment-368336581
X-GitHub-Login: vitiral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found the fix.

1. add `bintools = binutils.bintools;` to `hello.nix`
2. add `:$bintools/bin` to `PATH` in `build_hello.sh`

This is the top of `hello_builder.sh`: (I also added `inhert ... binutils`)
```
export PATH="$gnutar/bin:$gcc/bin:$gnumake/bin:$coreutils/bin:$gawk/bin:$gzip/bin:$gnugrep/bin:$gnused/bin:$binutils_unwrapped/bin:$bintools/bin"
echo "PATH=$PATH"
echo "binutils=$binutils"
echo "bintools=$bintools"
echo "binutils_unwrapped=$binutils_unwrapped"
```

It prints the following:
```
PATH=/nix/store/2p00w952ljb1172nsf3jm7nsjgsw5qpw-gnutar-1.30/bin:/nix/store/gqg2vrcq7krqi9rrl6pphvsg81sb8pjw-gcc-wrapper-7.3.0/bin:/nix/store/lhp5rw0dagi5mgqwr9i3x41240ba4ypz-gnumake-4.2.1/bin:/nix/store/cb3slv3
szhp46xkrczqw7mscy5mnk64l-coreutils-8.29/bin:/nix/store/j79xs2j519bmvq0gihz8ff4nw5aj3vlh-gawk-4.2.0/bin:/nix/store/d7895h1an2pgcd6a3vx3yb5fbg786lci-gzip-1.9/bin:/nix/store/s63b2myh6rxfl4aqwi9yxd6rq66djk33-gnugre
p-3.1/bin:/nix/store/navldm477k3ar6cy0zlw9rk43i459g69-gnused-4.4/bin:/bin:/nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin
binutils=/nix/store/cmxaqb5cbzy4jk26na842n6hy1s4yn19-binutils-wrapper-2.28.1
bintools=/nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1
binutils_unwrapped=
```
It seems that `binutils_unwrapped` is actually an empty string, which explains why it cannot find the required command.
