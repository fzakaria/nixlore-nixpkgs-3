From: "netixx" <netixx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't figure out why nix does not try to fetch from hydra
Date: Sat, 18 May 2019 15:20:13 +0000
Message-ID: <54589.c493684807@nixpkgs.nixlore.dev>
In-Reply-To: <54589@nixpkgs.nixlore.dev>
References: <54589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54589#issuecomment-493684807
X-GitHub-Login: netixx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out `cups` is required even on for a headless build [...](http://cr.openjdk.java.net/~ihse/demo-new-build-readme/common/doc/building.html#external-library-requirements)

I guess the problem is that hydra does not build the package specified by the `nixos/modules/config/no-x-libs.nix` overlay.

Is there any way to make hydra build those package as well ?
Or can I force the use of the standard/x11 package for java (ignoring the overlay set by `noXlibs`) ?
