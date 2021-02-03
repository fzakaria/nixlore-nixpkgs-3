From: "twhitehead" <twhitehead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: keyfinder has no binaries
Date: Wed, 03 Feb 2021 15:48:28 +0000
Message-ID: <18475.c772609056@nixpkgs.nixlore.dev>
In-Reply-To: <18475@nixpkgs.nixlore.dev>
References: <18475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18475#issuecomment-772609056
X-GitHub-Login: twhitehead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The KeyFinder derivation should also import `mkDerivation` and use that instead of `stdenv.mkDerivation` in order for the binaries to get properly wrapped to find their QT libraries (see [point 2](https://nixos.org/manual/nixpkgs/stable/#qt-default-nix-co-2) in the nixpkgs manual QT section).

That said, KeyFinder is [apparently unmaintained upstream](https://github.com/ibsh/is_KeyFinder/issues/110), and won't compile against `ffmpeg` instead of `libav`. This is an issue as the former is also unmaintained and has accumulated over 30 known CVEs listings against it (common vulnerabilities and exposures).

In the above bug report about this, you will see their was a recommendation to switch to Mixxx or keyfinder-cli (both of which are part of nixpkgs).
