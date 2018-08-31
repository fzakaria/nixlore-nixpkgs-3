From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell developPackage error: creating directory '/nix/var
Date: Fri, 31 Aug 2018 08:58:05 +0000
Message-ID: <45775.c417600292@nixpkgs.nixlore.dev>
In-Reply-To: <45775@nixpkgs.nixlore.dev>
References: <45775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45775#issuecomment-417600292
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The symlink is valid

But it's not dereferenced during import to the store.
```
{ pkgs ? import <nixpkgs> {} }:

pkgs.stdenv.mkDerivation {
  name = "test";
  version = "1";
  src = ./.;
  phases = [ "installPhase" ];
  installPhase = ''
    ls -l $src/symlink
    cp $src/symlink $out; # symlink points to a file outside ./
  '';
}
```
results in
```
these derivations will be built:
  /nix/store/1gwl1220gfd5i4b7vzdwwyvqsrzllarr-test.drv
building '/nix/store/1gwl1220gfd5i4b7vzdwwyvqsrzllarr-test.drv'...
installing
lrwxrwxrwx 7 nobody nogroup 26 Jan  1  1970 /nix/store/64ycv3s7a5qhick3bhknnlm18q13q92x-emptydir/symlink -> /home/sarah/scratch/target
cp: cannot stat '/nix/store/64ycv3s7a5qhick3bhknnlm18q13q92x-emptydir/symlink': No such file or directory
```
Or, without the sandbox but still using normal nixbld isolation
```
these derivations will be built:
  /nix/store/1gwl1220gfd5i4b7vzdwwyvqsrzllarr-test.drv
building '/nix/store/1gwl1220gfd5i4b7vzdwwyvqsrzllarr-test.drv'...
installing
lrwxrwxrwx 7 root root 26 Jan  1  1970 /nix/store/64ycv3s7a5qhick3bhknnlm18q13q92x-emptydir/symlink -> /home/sarah/scratch/target
cp: cannot stat '/nix/store/64ycv3s7a5qhick3bhknnlm18q13q92x-emptydir/symlink': Permission denied
```
