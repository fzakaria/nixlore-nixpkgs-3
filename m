From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slock: adds ability to add custom patches
Date: Sat, 23 Sep 2017 15:16:44 +0000
Message-ID: <29108.c331642051@nixpkgs.nixlore.dev>
In-Reply-To: <29108@nixpkgs.nixlore.dev>
References: <29108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29108#issuecomment-331642051
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this parameter meant to be used with [https://tools.suckless.org/slock/patches/](https://tools.suckless.org/slock/patches/) ?
If yes, IMHO, it is a little bit strange that user need to write something like the following in order to enable extra patches provided by upstream:
```
{
  nixpkgs.config.packageOverrides = pkgs: {
    slock = pkgs.slock.overrideDerivation (old: {
      patches = [ (pkgs.fetchurl {
                     url = "https://tools.suckless.org/slock/patches/slock-capscolor.diff" ;
                     sha256 = "0nnakvsnzfvq0s6kyvmf0fql29bnls75hli2vkm8smr1by86c9k6";
                   })];
    });
  };
}
```
Maybe extra options like `enableCapscolor`, `enableControlClear` would be better?

Edit: I mean, to write
```
{
  nixpkgs.config.packageOverrides = pkgs: {
    slock = pkgs.slock.overrideDerivation (old: {
      enableCapscolor = true;
      enableControlClear = true;
    });
  };
}
```
instead.
