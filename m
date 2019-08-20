From: "multun" <multun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Emacs irony doesn't build
Date: Tue, 20 Aug 2019 01:00:48 +0000
Message-ID: <66556.c522809883@nixpkgs.nixlore.dev>
In-Reply-To: <66556@nixpkgs.nixlore.dev>
References: <66556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66556#issuecomment-522809883
X-GitHub-Login: multun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn't work because of what seems to be an upstream bug in tar-mode.
Here's how to reproduce outside of nix:
 - open the tar file from [repro.zip](https://github.com/NixOS/nixpkgs/files/3522572/repro.zip) with emacs
 - `M-x eval-expression RET (package-tar-file-info)`

You'll get:

```
Debugger entered--Lisp error: (wrong-type-argument arrayp nil)
  tar--describe-as-link(nil)
  tar--check-descriptor(nil)
  tar-get-file-descriptor("irony-20190703.1732/irony-pkg.el")
  package-tar-file-info()
  eval((package-tar-file-info) nil)
  eval-expression((package-tar-file-info) nil nil 127)
  funcall-interactively(eval-expression (package-tar-file-info) nil nil 127)
  call-interactively(eval-expression record nil)
  command-execute(eval-expression record)
  execute-extended-command(nil "eval-expression" nil)
  funcall-interactively(execute-extended-command nil "eval-expression" nil)
  call-interactively(execute-extended-command nil nil)
  command-execute(execute-extended-command)
```

According to my experimentations, it only happens when the length of the package description file name length is 32 characters (so when the version is 13 characters long).

An horrific fix is to patch the version so that it's always not 13 characters long.

I spent quite a bit of time trying to debug this, but it turned out being way too intense as a first common lisp experience.

@matthewbauer @adisbladis what do you think ?
