From: "mjhoy" <mjhoy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package perl-Compress-Raw-Zlib build not isolated
Date: Sun, 21 Feb 2016 01:27:11 +0000
Message-ID: <107.c186716349@nixpkgs.nixlore.dev>
In-Reply-To: <107@nixpkgs.nixlore.dev>
References: <107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107#issuecomment-186716349
X-GitHub-Login: mjhoy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

running `nix-env -iA nixpkgs.perlPackages.CompressRawZlib` appears to work for me (osx 10.9, nixos-unstable), although there is this curious output:

```
LD_RUN_PATH="/nix/store/0s5i71y9rjnbzxlmr6msdvf48qva5v99-zlib-1.2.8/lib" cc  -bundle -undefined dynamic_lookup -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-Libsystem-osx-10.9.5/lib -fstack-protector Zlib.o  -o blib/arch/auto/Compress/Raw/Zlib/Zlib.bundle     \
   -L/nix/store/0s5i71y9rjnbzxlmr6msdvf48qva5v99-zlib-1.2.8/lib -lz     \

ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-Libsystem-osx-10.9.5/lib'
```
