From: "barryfm" <barryfm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Taffybar/Haskell GI packages broken
Date: Mon, 05 Oct 2020 16:00:47 +0000
Message-ID: <63500.c703726756@nixpkgs.nixlore.dev>
In-Reply-To: <63500@nixpkgs.nixlore.dev>
References: <63500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63500#issuecomment-703726756
X-GitHub-Login: barryfm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti @cohomology I can't build taffybar, but its dependencies built for me in my local overlay with:
```
gi-xlib = assert osuper.gi-xlib.version == "2.0.8";
  markUnbroken osuper.gi-xlib_2_0_9;
gi-gdkx11 = 
  addBuildDepends (oself.callHackage "gi-gdkx11" "3.0.10" {}) [ self.gtk3 ];
gi-dbusmenu = assert osuper.gi-dbusmenu.version == "0.4.7";
  markUnbroken osuper.gi-dbusmenu_0_4_8;
 gi-dbusmenugtk3 = assert osuper.gi-dbusmenugtk3.version == "0.4.8";
   markUnbroken osuper.gi-dbusmenugtk3_0_4_9;
```
The `gi-gtkx11.3.0.10" could be included in place of the gi-gtkx11_4_0_2 version which is dependent on gtk4. Is anyone experimenting with that here?

Although taffybar still has build errors, it would let me build my own set of gtk programs.

Although stackage `lts-16.xx` is still on the old `haskell-gi` setup, the newer nightly builds use `haskell-gi-0.24.5` and they are probably just waiting
for the ghc-9.x.x release and lts-16.xx is truely obsolete, and everything gets broken again. :-|
