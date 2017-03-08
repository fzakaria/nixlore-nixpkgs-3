From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rxvt_unicode.terminfo broken
Date: Wed, 08 Mar 2017 16:44:49 +0000
Message-ID: <23402.c285095622@nixpkgs.nixlore.dev>
In-Reply-To: <23402@nixpkgs.nixlore.dev>
References: <23402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23402#issuecomment-285095622
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi there! It looks right:

```
~> ls /run/current-system/sw/share/terminfo/r
rbcomm      rcons-color  regent200  rt6221        rxvt-256color  rxvt-cygwin-native
rbcomm-nam  rebus3180    regent25   rt6221-w      rxvt-88color   rxvt+pcfkeys
rbcomm-w    regent       regent40   rtpc          rxvt-basic     rxvt-unicode
rca         regent100    regent40+  rxvt          rxvt-color     rxvt-unicode-256color
rcons       regent20     regent60   rxvt-16color  rxvt-cygwin    rxvt-xpm

~> echo $TERMINFO_DIRS
/home/vertiv/.nix-profile/share/terminfo:/nix/var/nix/profiles/default/share/terminfo:/run/current-system/sw/share/terminfo
```

But I still get this:
```
/nix/store/jfwsrc0b70blmvzikhll73bzpbm4bb3f-set-environment:23: can't find terminal definition for rxvt-unicode-256color
/nix/store/jfwsrc0b70blmvzikhll73bzpbm4bb3f-set-environment:42: can't find terminal definition for rxvt-unicode-256color
```
