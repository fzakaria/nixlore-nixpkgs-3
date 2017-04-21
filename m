From: "jchildren" <jchildren@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: login manager (slim, lightdm) does not start the window manager
Date: Fri, 21 Apr 2017 14:11:18 +0000
Message-ID: <25068.c296201236@nixpkgs.nixlore.dev>
In-Reply-To: <25068@nixpkgs.nixlore.dev>
References: <25068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25068#issuecomment-296201236
X-GitHub-Login: jchildren
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also experienced this with lightdm/xmonad, the `.xsession` fix above lets me actually log in, but `xmonad --recompile` does not work. I have also noticed that `reboot` is also no longer permitted and there is a long output from stat when logging in non-graphically, though I am unsure if it is related.
```
stat: unrecognized option '--printf'
BusyBox v1.26.2 () multi-call binary.

Usage: stat [OPTIONS] FILE...

 <snipped for sanity>

WARNING: bad ownership on /nix/var/nix/gcroots/per-user/john
```
which seems to come from: https://github.com/NixOS/nixos/blob/master/modules/programs/shell.nix

edit: the permissions thing is something else unrelated
