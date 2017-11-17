From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mu: correctly install mu4e by moving it to emacs' load-path.
Date: Fri, 17 Nov 2017 12:33:41 +0000
Message-ID: <31722.c345232422@nixpkgs.nixlore.dev>
In-Reply-To: <31722@nixpkgs.nixlore.dev>
References: <31722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31722#issuecomment-345232422
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer is right. The correct solution is to adapt our `site-start.el` used in our emacs derivation. It does the following right now:

```
;;; NixOS specific load-path
(setq load-path
      (append (reverse (mapcar (lambda (x) (concat x "/share/emacs/site-lisp/"))
                               (split-string (or (getenv "NIX_PROFILES") ""))))
              load-path))
```

We should extend it to traverse one (or more?) levels into subdirectories and add them to `load-path` too. 

Note that this file isn't evaluated when Emacs is either started via `-q` or `-Q` (which is expected).
