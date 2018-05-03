From: "voobscout" <voobscout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: anonscm.debian.org has migrated to salsa.debian.org!
Date: Thu, 03 May 2018 22:53:22 +0000
Message-ID: <39927.c386460774@nixpkgs.nixlore.dev>
In-Reply-To: <39927@nixpkgs.nixlore.dev>
References: <39927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39927#issuecomment-386460774
X-GitHub-Login: voobscout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer Do you want me to open PR for this?

```nix
self: super:

let
  patch-name-regex = "(.*fix-medium-font.*)";
  patch-old = with builtins; filter (x: let p = match patch-name-regex (toString(x)); in if p == null then false else true) super.qt48.patches;
  patch-new = super.fetchpatch {
    name = "fix-medium-font.patch";
    url = "https://salsa.debian.org/qt-kde-team/qt/qt4-x11/raw/" +
      "21b342d71c19e6d68b649947f913410fe6129ea4/debian/patches/kubuntu_39_fix_medium_font.diff";
    sha256 = "0bli44chn03c2y70w1n8l7ss4ya0b40jqqav8yxrykayi01yf95j";
  };
  proper-patches = (super.lib.lists.remove patch-old super.qt48.patches) ++ [ patch-new ];
in

{
  qt48 = super.qt48.overrideAttrs ( oldAttrs: {
    patches = proper-patches;
  });
}
```
I am not sure where to stick this, I got it in my nixpkgs.overlays section, not to mention the fact that I am not confident this solution is either correct or working, since I got stuck rebuilding my system with a few broken pkgs.

Correct me please, if this is the wrong way of fixing that specific case.
