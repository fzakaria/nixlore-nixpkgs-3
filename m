From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd fails to cross-compile
Date: Thu, 03 Jan 2019 19:01:57 +0000
Message-ID: <53207.c451243318@nixpkgs.nixlore.dev>
In-Reply-To: <53207@nixpkgs.nixlore.dev>
References: <53207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53207#issuecomment-451243318
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did not test on master or any of the channels, but with https://github.com/NixOS/nixpkgs/pull/53123 I was able to cross-compile `systemd`:
```
$ nix-build -A pkgsCross.raspberryPi.systemd
/nix/store/m69vz0zsx9yfqv94l7k8zgsfdwszadc6-systemd-239-armv6l-unknown-linux-gnueabihf
```
It also succeeded with `arm64-multiplatform`. Note there are still some remaining references to the build packages.
