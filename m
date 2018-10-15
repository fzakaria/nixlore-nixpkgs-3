From: "kwohlfahrt" <kwohlfahrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pytorch-0.4.1 fails to build
Date: Mon, 15 Oct 2018 09:17:22 +0000
Message-ID: <48158.c429769242@nixpkgs.nixlore.dev>
In-Reply-To: <48158@nixpkgs.nixlore.dev>
References: <48158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48158#issuecomment-429769242
X-GitHub-Login: kwohlfahrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That doesn't help, I still get the same error with `nix --option sandbox false run "(with import <nixpkgs> {}; pkgs.python3.withPackages (ps: [ ps.pytorch ]))"`

However, a sample nix that just does `ls -l /sys` as its `checkPhase` also fails:
```
> nix build "(with import <nixpkgs> {}; callPackage ./sample.nix {})" --keep-failed 
note: keeping build directory '/tmp/nix-build-sys-test.drv-9'
builder for '/nix/store/8adx6qdr0a911hac8dypqaxdjq10q7if-sys-test.drv' failed with exit code 2; last 3 log lines:
  installing
  running tests
  ls: cannot access '/sys': No such file or directory
[0 built (1 failed), 0.0 MiB DL]
error: build of '/nix/store/8adx6qdr0a911hac8dypqaxdjq10q7if-sys-test.drv' failed
```
`sample.nix`:
```
{ stdenv }:

stdenv.mkDerivation {
  name = "sys-test";

  src = ./.;

  phases = [ "installPhase" "checkPhase" ];
  installPhase = ''
    mkdir -p $out
  '';

  doCheck = true;
  checkPhase = ''
    ls -l /sys
  '';
}
```
Am I doing something wrong here?
