From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing a lot of translation in plasma5-based system.
Date: Wed, 10 Oct 2018 21:53:04 +0000
Message-ID: <37741.c428746562@nixpkgs.nixlore.dev>
In-Reply-To: <37741@nixpkgs.nixlore.dev>
References: <37741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37741#issuecomment-428746562
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I threw some strace at the problem as well, I can confirm the findings of @lheckemann that the partial translation comes from the applications having access to their own `.mo` files, but can't find the KDE Frameworks libraries' `.mo` files in `/run/current-system/sw/share/locale`.

Sadly, I couldn't find a viable solution to get those on path either. :disappointed:

As a concrete example, `strace` shows dolphin requires the translation files from `kxmlgui`, `kconfigwidgets` and `kio`, and adding their shared directories to the `XDG_DATA_DIRS` path is enough to get a fully translated dolphin:

```
env XDG_DATA_DIRS=$XDG_DATA_DIRS:/nix/store/glrflj9nghjh20700jaa656zlg2ib8sv-kxmlgui-5.49.0/share:/nix/store/hh9pca9r34xaqrlnd2zy2zn0vmxzi2fx-kconfigwidgets-5.49.0/share:/nix/store/4zidp8vdiy3yy07jbamk35d82rx6x5sl-kio-5.49.0/share dolphin
```
