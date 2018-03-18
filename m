From: "vonpost" <vonpost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qtwebengine is not being built with proprietary codecs
Date: Sun, 18 Mar 2018 12:37:03 +0000
Message-ID: <36729.c373995187@nixpkgs.nixlore.dev>
In-Reply-To: <36729@nixpkgs.nixlore.dev>
References: <36729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36729#issuecomment-373995187
X-GitHub-Login: vonpost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disclaimer: I know very little about Qt in general

I was just following the way it was done in the Arch AUR package for qtwebengine when they moved to Qt 5.10, you can see it here: https://git.archlinux.org/svntogit/packages.git/diff/trunk/PKGBUILD?h=packages/qt5-webengine&id=7b5e4be8076c2f4bbdb1343227c2ace9159e91ac

My interpretation is that usually qmake is configured prior to building and `--`. which usually signals end of options in Unix, it enables adding configuration options at the moment of building (these are not interpreted as the normal options of qmake, which mostly are variable assignments like `WEBENGINE+=<option>`). Since I wasn't able to understand the qt nix expressions well enough I couldn't find where this configuration was done, so I just opted the same way of configuring with the makeflags like AUR
