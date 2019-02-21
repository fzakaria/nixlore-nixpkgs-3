From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] all-packages.nix: cleanup, remove `res.` (next stage super)
Date: Thu, 21 Feb 2019 08:42:14 +0000
Message-ID: <56119.c465911399@nixpkgs.nixlore.dev>
In-Reply-To: <56119@nixpkgs.nixlore.dev>
References: <56119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56119#issuecomment-465911399
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is not with just removing `res`, but with overrides in general. I've described an example at https://github.com/NixOS/nixpkgs/pull/55061#issuecomment-460052013, which this PR doesn't touch at all (but problem exists!)

I imagine another solution (at least for pinentry case):
```
inherit (rec {
  pinentry = callPackage ../tools/security/pinentry {
    libcap = if stdenv.isDarwin then null else libcap;
  };
  pinentry_ncurses = pinentry.override {
    gtk2 = null;
  };

  pinentry_emacs = pinentry.override {
    enableEmacs = true;
  };

  pinentry_gnome = pinentry.override {
    inherit gcr;
  };

  pinentry_qt4 = pinentry.override {
    qt = qt4;
  };

  pinentry_qt5 = pinentry.override {
    qt = qt5.qtbase;
  };  
})
  pinentry
  pinentry_ncurses
  pinentry_emacs
  pinentry_gnome
  pinentry_qt4
  pinentry_qt5
;
```
In that case there will be no common ancestor, so overrides will behave better (for a while). It is also slightly more verbose, to discourage such pattern use in `all-packages.nix`.

The changes, which don't use `override` are fine IMO.
