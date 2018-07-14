From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dontStrip has no effect on Haskell packages
Date: Sat, 14 Jul 2018 01:08:25 +0000
Message-ID: <43506.c404987736@nixpkgs.nixlore.dev>
In-Reply-To: <43506@nixpkgs.nixlore.dev>
References: <43506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43506#issuecomment-404987736
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-build --expr 'with import <nixpkgs> {}; haskell.lib.overrideCabal haskellPackages.hello (old: { dontStrip = true; postInstall = "${pkgs.file}/bin/file dist/build/hello/hello $out/bin/hello"; })'`
```
...
dist/build/hello/hello:                                              ELF 64-bit LSB executable, x86-64, version 1 (SYSV), dynamically linked, interpreter /nix/store/2kcrj1ksd2a14bm5sky182fv2xwfhfap-glibc-2.26-131/lib/ld-linux-x86-64.so.2, for GNU/Linux 2.6.32, with debug_info, not stripped
/nix/store/4anj1rmy0y4g9fkmcx0kzhf9jjmqwxvk-hello-1.0.0.2/bin/hello: ELF 64-bit LSB executable, x86-64, version 1 (SYSV), dynamically linked, interpreter /nix/store/2kcrj1ksd2a14bm5sky182fv2xwfhfap-glibc-2.26-131/lib/ld-linux-x86-64.so.2, for GNU/Linux 2.6.32, stripped
...
```
