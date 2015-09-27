From: "ardumont" <ardumont@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [question] emacs+nix as self-contained?
Date: Sun, 27 Sep 2015 16:38:28 +0000
Message-ID: <10072.c143575704@nixpkgs.nixlore.dev>
In-Reply-To: <10072@nixpkgs.nixlore.dev>
References: <10072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10072#issuecomment-143575704
X-GitHub-Login: ardumont
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is this the right way to go?

Maybe not but it mostly works.

To add some information on my tryout, here is a sample of `M-x elpy-config` (from emacs' elpy mode), which scans the emacs' env using some python code):

``` txt
Virtualenv........: None
RPC Python........: 3.4.3 (/nix/store/lwz7kmb4jzgh3da04p1pa723i6084xk0-python3-3.4.3/bin/python3)
Interactive Python: python3 (/nix/store/lwz7kmb4jzgh3da04p1pa723i6084xk0-python3-3.4.3/bin/python3)
Emacs.............: 24.5.2
Elpy..............: 1.0 (Python), 1.9.0 (Emacs Lisp)
Jedi..............: 0.8.1 (0.9.0 available)
Rope..............: Not found (0.10.2 available)
Importmagic.......: 0.1.3
Autopep8..........: 0.1.3
Syntax checker....: pyflakes (/nix/store/kczy1i3b4ga6z1q9d312v3g1zgh4lwri-python3.4-pyflakes-0.9.2/bin/pyflakes)
```

Note: Like i said on previous comment, most libraries/binaries are seen but some are not.
The rope library and the binary virtualenv are not seen... (and I still don't know as of yet)

Elpy looks up python binaries first (so python2), so here is the needed emacs' setup for python3 if some were to be interested:

``` lisp
(use-package python
  :config
  (custom-set-variables '(python-shell-interpreter "python3")
                        '(python-shell-buffer-name "Python3")))

;; elpy uses some of `python` mode's variables...
(use-package elpy
  :config
  (custom-set-variables '(elpy-rpc-python-command "python3")
                        '(elpy-test-discover-runner-command '("python3" "-m" "unittest"))))
```

Note: (EDIT) For reproductibility, this depends on the following #10043, #10071 and #10096 

Cheers,
