From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dvtm doesn't build for aarch64
Date: Sun, 05 Apr 2020 11:52:29 +0000
Message-ID: <83575.c609404088@nixpkgs.nixlore.dev>
In-Reply-To: <83575@nixpkgs.nixlore.dev>
References: <83575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83575#issuecomment-609404088
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, now I notice you are trying to build it from a different machine and use `pkgsCross`. My last advice would be to visit: https://nixos.org/nixpkgs/manual/#chap-cross

I'm suspecting that a different `*Inputs` attribute should be used here:

https://github.com/NixOS/nixpkgs/blob/f601ab37c2fb7e5f65989a92df383bcd6942567a/pkgs/tools/misc/dvtm/dvtm.nix#L12

Besides that linked part of the docs, there's https://nixos.org/nixpkgs/manual/#ssec-stdenv-dependencies which should be even more relevant.
