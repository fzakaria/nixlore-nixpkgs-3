From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking issue for wrapQtAppsHook
Date: Fri, 26 Jul 2019 13:59:29 +0000
Message-ID: <65399.c515464616@nixpkgs.nixlore.dev>
In-Reply-To: <65399@nixpkgs.nixlore.dev>
References: <65399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65399#issuecomment-515464616
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So, is using `{ fetchurl, qt5 }: qt5.mkDerivation { ... }` ok?

I'm sorry for being unclear. What I mean is, you should write
```
{ mkDerivation }: mkDerivation { ... }
```
and call the package with `qt5.callPackage` or `libsForQt5.callPackage`.

> If the manual changed (new recommended way to write expressions for Qt apps), why shouldn't every expression be updated to follow the latest guideline?

The prior version of the manual is still [on the NixOS website](http://nixos.org/nixpkgs/manual). The recommended way to write expressions for Qt applications has not changed. I updated the manual to include information about `wrapQtAppsHook` because that is new. Using `stdenv.mkDerivation` with Qt applications has always been unsupported. Expressions that already conformed to the manual do not need to be updated. Expressions that did unsupported things before are probably broken now.
