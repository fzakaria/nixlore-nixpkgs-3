From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rxvt_unicode.terminfo broken
Date: Wed, 08 Mar 2017 20:51:25 +0000
Message-ID: <23402.c285165132@nixpkgs.nixlore.dev>
In-Reply-To: <23402@nixpkgs.nixlore.dev>
References: <23402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23402#issuecomment-285165132
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I run just `zsh` by itself, the error doesn't appear and term sequences work properly. The issue is when launching Zsh as the login shell:

```
vertiv@loefah ~> zsh                                                                                                                                                                                                                 
vertiv@loefah ~> sudo login                                                                                                                                                                                                         1
loefah login: vertiv
Password: 
export TERMINFO_DIRS="$HOME/.nix-profile/share/terminfo:/nix/var/nix/profiles/default/share/terminfo:/run/current-system/sw/share/terminfo"
+/nix/store/jfwsrc0b70blmvzikhll73bzpbm4bb3f-set-environment:25> export TERMINFO_DIRS=/home/vertiv/.nix-profile/share/terminfo:/nix/var/nix/profiles/default/share/terminfo:/run/current-system/sw/share/terminfo
/nix/store/jfwsrc0b70blmvzikhll73bzpbm4bb3f-set-environment:25: can't find terminal definition for rxvt-unicode-256color
unsetopt XTRACE VERBOSE
+/nix/store/jfwsrc0b70blmvzikhll73bzpbm4bb3f-set-environment:26> unsetopt XTRACE VERBOSE
export TERM=$TERM
+/nix/store/jfwsrc0b70blmvzikhll73bzpbm4bb3f-set-environment:46> export TERM=rxvt-unicode-256color
/nix/store/jfwsrc0b70blmvzikhll73bzpbm4bb3f-set-environment:46: can't find terminal definition for rxvt-unicode-256color
unsetopt XTRACE VERBOSE
+/nix/store/jfwsrc0b70blmvzikhll73bzpbm4bb3f-set-environment:47> unsetopt XTRACE VERBOSE

vertiv@loefah ~
 % pgrep zsh -la
17636 -zsh
17765 zsh
17949 -zsh
```
