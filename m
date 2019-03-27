From: "tilpner" <tilpner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] minetime: init at 1.4.12
Date: Wed, 27 Mar 2019 09:15:55 +0000
Message-ID: <56259.c477053595@nixpkgs.nixlore.dev>
In-Reply-To: <56259@nixpkgs.nixlore.dev>
References: <56259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56259#issuecomment-477053595
X-GitHub-Login: tilpner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure. I checked out standardnotes-appimagetools and picked all Appimage-related commits (`g cherry-pick 6dcdf27 056d827 58ce19e`).

I think 58ce19e097a9bc099bf86b45ca9317fddb59ccd0 is the one breaking it, not fixing it.

```
~/dev/nixpkgs test > g reset --hard dtz/feature/minetime
HEAD is now at acf3067fda7 minetime: 1.4.11 -> 1.4.12
~/dev/nixpkgs test > g merge --no-edit tilpner/standardnotes-appimagetools
Merge made by the 'recursive' strategy.
 pkgs/applications/editors/standardnotes/default.nix | 24 ++++++------------------
 1 file changed, 6 insertions(+), 18 deletions(-)
~/dev/nixpkgs test > nix-instantiate -A standardnotes
error: 'wrapAppImage' at /home/till/dev/nixpkgs/pkgs/build-support/appimage/default.nix:36:18 called without required argument 'extraPkgs', at /home/till/dev/nixpkgs/pkgs/build-support/appimage/default.nix:55:62
~/dev/nixpkgs test > g revert --no-edit 58ce19e097a9bc0
[test a71c178fec5] Revert "appimageTools: small simplification"
 Date: Wed Mar 27 10:32:18 2019 +0100
 1 file changed, 2 insertions(+)
~/dev/nixpkgs test > nix-instantiate -A standardnotes
warning: you did not specify '--add-root'; the result might be removed by the garbage collector
/nix/store/ks7aw47l6zac25150jfnpwhjmap1c2dn-standardnotes-2.3.12.drv
```
