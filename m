From: "jirkadanek" <jirkadanek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dart: 0.4 -> 1.16.1
Date: Fri, 03 Jun 2016 09:31:32 +0000
Message-ID: <15947.c223534085@nixpkgs.nixlore.dev>
In-Reply-To: <15947@nixpkgs.nixlore.dev>
References: <15947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15947#issuecomment-223534085
X-GitHub-Login: jirkadanek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@groxxda default unpackPhase does not unzip it for me,

```
$ nix-env -f nixpkgs -i dart
replacing old ‘dart-1.16.1’
installing ‘dart-1.16.1’
download-from-binary-cache.pl: still waiting for ‘https://cache.nixos.org/i4fv222893f2dybhvxd19308z1sns8rx.narinfo’ after 5 seconds...
these derivations will be built:
/nix/store/a4zqnx92bj58j4c9mhyyxjl4q6bk5qdg-dart-1.16.1.drv
building path(s) ‘/nix/store/i4fv222893f2dybhvxd19308z1sns8rx-dart-1.16.1’
unpacking sources
unpacking source archive /nix/store/bpi2j1gri3w3hrxfw0zk132fvw6g2kfh-dartsdk-linux-x64-release.zip
do not know how to unpack source archive /nix/store/bpi2j1gri3w3hrxfw0zk132fvw6g2kfh-dartsdk-linux-x64-release.zip
builder for ‘/nix/store/a4zqnx92bj58j4c9mhyyxjl4q6bk5qdg-dart-1.16.1.drv’ failed with exit code 1
error: build of ‘/nix/store/a4zqnx92bj58j4c9mhyyxjl4q6bk5qdg-dart-1.16.1.drv’ failed
```

Looking at https://github.com/NixOS/nixpkgs/blob/master/pkgs/stdenv/generic/setup.sh#L497 suggests that it does not know about zips.
