From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: improve setup hook
Date: Wed, 01 Apr 2020 11:47:57 +0000
Message-ID: <82604.c607201755@nixpkgs.nixlore.dev>
In-Reply-To: <82604@nixpkgs.nixlore.dev>
References: <82604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82604#issuecomment-607201755
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to have broken byte-compilation of some packages with dependencies (?). I think building helm is sufficient to show the difference.

Bad log (current master: 5e37578dd94365236e5b82795eb92a6e6fc90f68)
```
[...]
Generating autoloads for helm-utils.el...
Generating autoloads for helm-utils.el...done
Generating autoloads for helm-x-files.el...
Generating autoloads for helm-x-files.el...done
Wrote /nix/store/is6yy3nvp3av9mmhrmh1ka5zyg4xdy08-emacs-helm-20200325.757/share/emacs/site-lisp/elpa/helm-20200325.757/helm-autoloads.el
Wrote /nix/store/is6yy3nvp3av9mmhrmh1ka5zyg4xdy08-emacs-helm-20200325.757/share/emacs/site-lisp/elpa/helm-20200325.757/helm-autoloads.el
Unable to activate package `helm'.
Required package `async-1.9.4' is unavailable
Parsing tar file...
Parsing tar file...done
@nix { "action": "setPhase", "phase": "fixupPhase" }
post-installation fixup
```

With this reverted, the log shows:
```
[...]
Generating autoloads for helm-utils.el...
Generating autoloads for helm-utils.el...done
Generating autoloads for helm-x-files.el...
Generating autoloads for helm-x-files.el...done
Wrote /nix/store/y3jv0l1dhbi8ndrrcslq4b6x0zjqwsi5-emacs-helm-20200325.757/share/emacs/site-lisp/elpa/helm-20200325.757/helm-autoloads.el
Wrote /nix/store/y3jv0l1dhbi8ndrrcslq4b6x0zjqwsi5-emacs-helm-20200325.757/share/emacs/site-lisp/elpa/helm-20200325.757/helm-autoloads.el
Checking /nix/store/y3jv0l1dhbi8ndrrcslq4b6x0zjqwsi5-emacs-helm-20200325.757/share/emacs/site-lisp/elpa/helm-20200325.757...
Compiling /nix/store/y3jv0l1dhbi8ndrrcslq4b6x0zjqwsi5-emacs-helm-20200325.757/share/emacs/site-lisp/elpa/helm-20200325.757/helm-adaptive.el...
Compiling /nix/store/y3jv0l1dhbi8ndrrcslq4b6x0zjqwsi5-emacs-helm-20200325.757/share/emacs/site-lisp/elpa/helm-20200325.757/helm-autoloads.el...
Compiling /nix/store/y3jv0l1dhbi8ndrrcslq4b6x0zjqwsi5-emacs-helm-20200325.757/share/emacs/site-lisp/elpa/helm-20200325.757/helm-bookmark.el..
```

Bad `EMACSLOADPATH` (current master: 5e37578dd94365236e5b82795eb92a6e6fc90f68):
```
$ echo $EMACSLOADPATH  | tr : '\n' | sort | uniq

/nix/store/1rx6bbd0fcw7h0shz1drrhza1flpvh0w-emacs-26.3/share/emacs/site-lisp
/nix/store/6yrc5i04cgg48c1xw23r6k4q7n9aq2l7-emacs-helm-core-20200306.1417/share/emacs/site-lisp/elpa/helm-core-20200306.1417
/nix/store/g4vvyzk40wm915idfwwaigifw0rd2936-emacs-async-20200113.1745/share/emacs/site-lisp/elpa/async-20200113.1745
/nix/store/qn020lhlgy63lj12d8q55sv4rm6wlfhi-emacs-popup-20160709.1429/share/emacs/site-lisp/elpa/popup-20160709.1429
```

Good `EMACSLOADPATH` (current master + revert of 2d2de743d0ece3931c01a04043c218b76dfc5cf6)
```
$ echo $EMACSLOADPATH  | tr : '\n' | sort | uniq

/nix/store/1rx6bbd0fcw7h0shz1drrhza1flpvh0w-emacs-26.3/share/emacs/site-lisp
/nix/store/fxl47vg1hlz0m0v0wrlwygvs86w22z51-emacs-popup-20160709.1429/share/emacs/site-lisp
/nix/store/mj2s5vb156pjsz40gqdb7a7jr52xy71v-emacs-async-20200113.1745/share/emacs/site-lisp
/nix/store/vn6p6ikix8vf6klc81hmrlfa5fa0fr92-emacs-helm-core-20200306.1417/share/emacs/site-lisp
```
