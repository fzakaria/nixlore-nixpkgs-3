From: "alex-ameen" <alex-ameen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Depending on a lisp package in lispPackages doesn't make the package's asd files available to ASDF
Date: Wed, 17 Jul 2019 08:47:18 +0000
Message-ID: <35306.c512162977@nixpkgs.nixlore.dev>
In-Reply-To: <35306@nixpkgs.nixlore.dev>
References: <35306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35306#issuecomment-512162977
X-GitHub-Login: alex-ameen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reviving this because there are so few posts about CLISP on NixOS and this took me a really long time to debug. Hopefully it saves someone.
 
My dirty solution to use `sbcl` (NOT `common-lisp.sh`!):

1. Added a million lispPackage dependencies to my user's profile.
2. Installed Quicklisp and initialized with `quicklisp init`.
3. Filled out SBCLRC with the following
```
;-*- mode: lisp -*- file: .sbclrc

(defun in-home-dir (subdir)
  (merge-pathnames subdir (user-homedir-pathname)))

;; Lets make sure we didn't get some wonky temporary HOME
(princ #\newline)
(princ (concatenate 'string "Home: " (namestring (user-homedir-pathname))))

#-quicklisp
(let ((quicklisp-init (in-home-dir "quicklisp/setup.lisp")))
  (when (probe-file quicklisp-init)
    (load quicklisp-init)))
#-asdf (require :asdf)

(ql:quickload :linedit :silent t)
(ql:quickload :cffi :silent t)
(ql:quickload :cl-ppcre :silent t)

;; Pretty this up with `let` and what not...
(defparameter *home-libs* (in-home-dir ".nix-profile/lib/"))
(defparameter *nix-cl-settings-dir*
  (in-home-dir ".nix-profile/lib/common-lisp-settings"))
(defparameter *nix-cl-settings-scripts*
  (directory (concatenate 'string (namestring *nix-cl-settings-dir*)
                          "/*-path-config.sh")))

(defun source-file (f)
  (concatenate 'string "source " (namestring f) "; "))

(defparameter *nix-cl-libs*
  (cl-ppcre:split ":" (uiop:run-program
                       (format nil "~{~A~}"
                               (nconc
                                (mapcar #'source-file *nix-cl-settings-scripts*)
                                '("echo \"${NIX_LISP_LD_LIBRARY_PATH}\";")))
                       :output
                       '(:string :stripped t))))

(pushnew *home-libs* cffi:*foreign-library-directories*)
(loop for l in *nix-cl-libs* do (pushnew (car(directory l))
                                         cffi:*foreign-library-directories*))


;;; Check for `--no-linedit` command-line option.
;; For any of this to work you need to have installed `linedit`
;; To do so run `(ql:quickload "linedit")`
(if (member "--no-linedit" sb-ext:*posix-argv* :test 'equal)
  (setf sb-ext:*posix-argv*
        (remove "--no-linedit" sb-ext:*posix-argv* :test 'equal))
  (when (interactive-stream-p *terminal-io*)
    (require :sb-aclrepl)
    (linedit:install-repl :wrap-current t)))
```

I swear that this is what `quicklisp-to-nix` is supposed to do, but it refused to work for me on anything with library dependencies, so I resorted to this. This also conveniently "just works" with Emacs and all that jazz without any fussing. `cl+ssl` FINALLY works with this method unlike `common-lisp.sh` and `quicklisp-to-nix`.
