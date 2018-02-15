From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox 58: does not produce any sound
Date: Thu, 15 Feb 2018 22:14:53 +0000
Message-ID: <34822.c366079682@nixpkgs.nixlore.dev>
In-Reply-To: <34822@nixpkgs.nixlore.dev>
References: <34822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34822#issuecomment-366079682
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So no, it's another issue. I can't build firefox right now, you could try the patch with something like this
```nix
{ pkgs ? import <nixpkgs> { } }:

let
  patched = pkgs.firefox-unwrapped.overrideDerivation (base: {
    patches = base.patches ++ [
      (pkgs.fetchpatch {
        url    = "https://hg.mozilla.org/mozilla-central/raw-diff/b2a41379cc75/security/sandbox/linux/moz.build";
        sha256 = "1kdhkx3xaaw3vh5dfl42y0f7gmbis1aqfv0xyqpcq2j8pjmx7afz";
      })
    ];
  });

in 
  pkgs.wrapFirefox patched { }
```
