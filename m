From: "thblt" <thblt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mu: correctly install mu4e by moving it to emacs' load-path.
Date: Fri, 17 Nov 2017 11:18:21 +0000
Message-ID: <31722.c345217320@nixpkgs.nixlore.dev>
In-Reply-To: <31722@nixpkgs.nixlore.dev>
References: <31722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31722#issuecomment-345217320
X-GitHub-Login: thblt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are you sure it's not the same as #18146 (comment) ?

I can confirm than on NixOS with emacs and mu4e installed from nix-env, `emacs -q` (not `-Q`) is unable to find mu4e when `(require)`d.  In [my config](https://github.com/thblt/.emacs.d/blob/master/dotemacs.org#general), I use the following bit of magic to correctly locate mu4e:

``` elisp
(eval-and-compile (let ((mu4epath
                          (concat
                           (file-name-directory
                            (file-truename
                             (executable-find "mu")))
                           "../share/emacs/site-lisp/mu4e")))
                     (when (and
                            (string-prefix-p "/nix/store/" mu4epath)
                            (file-directory-p mu4epath))
                       (message "Adding %s to load-path" (file-truename mu4epath))
                       (add-to-list 'load-path (file-truename mu4epath)))))
```

It works because only mu4e is concerned, but probably wouldn't scale well.
