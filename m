From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature request: respect meta.version in fetchurl output hash
Date: Thu, 16 Aug 2018 14:20:38 +0000
Message-ID: <43510.c413562482@nixpkgs.nixlore.dev>
In-Reply-To: <43510@nixpkgs.nixlore.dev>
References: <43510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43510#issuecomment-413562482
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think smth was changed in Nix 2.0 and this is no longer required.
```
[danbst@station:~/dev/nixos-tests]$ nix-build -E 'let version = "1.2.0"; in with import <nixpkgs>{}; fetchurl {
    url = "https://github.com/graknlabs/grakn/releases/download/v${version}/grakn-dist-${version}.tar.gz";
    sha256 = "0hjsfj0m80nhd6mdj2m3razamqhqavpvjx80v1nsgfrypp4lr88f";
  }'
these derivations will be built:
  /nix/store/7i1r7bq8ms8i297rbwp3r3w28mg4msws-grakn-dist-1.2.0.tar.gz.drv
building '/nix/store/7i1r7bq8ms8i297rbwp3r3w28mg4msws-grakn-dist-1.2.0.tar.gz.drv'...

trying https://github.com/graknlabs/grakn/releases/download/v1.2.0/grakn-dist-1.2.0.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   613    0   613    0     0   1116      0 --:--:-- --:--:-- --:--:--  1118
100  141M  100  141M    0     0  1074k      0  0:02:14  0:02:14 --:--:-- 1393k
/nix/store/scxvp1rgd2y29swds26dc8ln2ff5dcm0-grakn-dist-1.2.0.tar.gz
```
Now we can see result isn't rebuilt:
```
[danbst@station:~/dev/nixos-tests]$ nix-build -E 'let version = "1.2.0"; in with import <nixpkgs>{}; fetchurl {
    url = "https://github.com/graknlabs/grakn/releases/download/v${version}/grakn-dist-${version}.tar.gz";
    sha256 = "0hjsfj0m80nhd6mdj2m3razamqhqavpvjx80v1nsgfrypp4lr88f";
  }'
/nix/store/scxvp1rgd2y29swds26dc8ln2ff5dcm0-grakn-dist-1.2.0.tar.gz
```
But it is rebuilt if I change version (and `url` therefore):
```
[danbst@station:~/dev/nixos-tests]$ nix-build -E 'let version = "1.2.1"; in with import <nixpkgs>{}; fetchurl {
    url = "https://github.com/graknlabs/grakn/releases/download/v${version}/grakn-dist-${version}.tar.gz";
    sha256 = "0hjsfj0m80nhd6mdj2m3razamqhqavpvjx80v1nsgfrypp4lr88f";
  }'
these derivations will be built:
  /nix/store/6is9g4r0nc3nav5lxsw24z6vvcgjgf2d-grakn-dist-1.2.1.tar.gz.drv
building '/nix/store/6is9g4r0nc3nav5lxsw24z6vvcgjgf2d-grakn-dist-1.2.1.tar.gz.drv'...

trying https://github.com/graknlabs/grakn/releases/download/v1.2.1/grakn-dist-1.2.1.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404 Not Found
error: cannot download grakn-dist-1.2.1.tar.gz from any mirror
builder for '/nix/store/6is9g4r0nc3nav5lxsw24z6vvcgjgf2d-grakn-dist-1.2.1.tar.gz.drv' failed with exit code 1
error: build of '/nix/store/6is9g4r0nc3nav5lxsw24z6vvcgjgf2d-grakn-dist-1.2.1.tar.gz.drv' failed
```
cc @edolstra perhaps manual https://nixos.org/nix/manual/#fixed-output-drvs should be updated to NOT show `fetchurl` as an example of fixed-output drv.
