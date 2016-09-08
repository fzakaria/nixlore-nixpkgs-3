From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs: subdirs.el isn't being loaded properly from load-path
Date: Thu, 08 Sep 2016 07:49:46 +0000
Message-ID: <18146.c245520362@nixpkgs.nixlore.dev>
In-Reply-To: <18146@nixpkgs.nixlore.dev>
References: <18146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18146#issuecomment-245520362
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peterhoeg if `load-path` includes `/nix/store/xxx-emacs-packages-deps/share/emacs/site-lisp`, everything is fine. Just make sure
- the site file is loaded (don't start Emacs with `-Q` or `--no-site-file`)
- `(package-initialize)` is executed

If I put your Nix expression in a `peter.nix` and do the following, everything works:
1. `$ nix-build peter.nix`
2. `$ ./result/bin/emacs --no-init-file`
3. `(require notmuch)`
4. `M-x notmuch`
