From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsi686Linux.qt5.qtbase fails to build
Date: Wed, 26 Jun 2019 21:45:38 +0000
Message-ID: <63829.c506057234@nixpkgs.nixlore.dev>
In-Reply-To: <63829@nixpkgs.nixlore.dev>
References: <63829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63829#issuecomment-506057234
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think previously this was fixed by using gcc6 instead of gcc7. Something like this for qtbase:

```
 // (stdenv.lib.optionalAttrs (stdenv.cc.isGNU && stdenv.hostPlatform.isi686) {
      stdenv = overrideCC stdenv gcc6; # with gcc-7: undefined reference to `__divmoddi4'
    }))
```
