From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: heroku fails to run due to invalid interpreter
Date: Fri, 06 May 2016 08:09:01 +0000
Message-ID: <15262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15262
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The `heroku` package is broken immediately after installation as the package it downloads has an invalid `interpreter` set.

Additionally, the `ld-linux-x86-64.so.2` symlink is not present in `/run/current-system/sw/lib` (this may be a different issue)
### Steps to reproduce

First install `nix-env -i heroku`

Then:
```
$ heroku
Installing Heroku Toolbelt v4... done.
For more information on Toolbelt v4: https://github.com/heroku/heroku-cli
Error running: /home/peter/.local/share/heroku/cli/bin/heroku with [/home/peter/.heroku/heroku-cli version]
panic: no such file or directory

<the trace has been cut - not relevant>
```
Notice the interpreter:
```
$ file ~/.local/share/heroku/cli/bin/heroku
file /home/peter/.local/share/heroku/cli/bin/heroku: ELF 64-bit LSB executable, x86-64, version 1 (SYSV), dynamically linked, interpreter /lib64/ld-linux-x86-64.so.2, not stripped
```
If I then try to set the interpreter using `patchelf`, I get an error about a missing section:
```
$ patchelf --set-interpreter /nix/store/pv9sza1cf2kpawck7wbwdnhlip5h57lg-glibc-2.23/lib/ld-linux-x86-64.so.2 heroku                                                             ~/.local/share/heroku/cli/bin
cannot find section
```
And furthermore, the `ld-linux-x86-64.so.2` symlink is not present in `/run/current-system/sw/lib` (this may be a different issue).

The only way I can get heroku to run, is to manually make a symlink in /lib64 to the `ld-linux-x86-64.so.2` file in the nix store. Heroku then runs.
## Technical details
- NixOS: 16.09.git.01f57df (Flounder)
- Nix: nix-env (Nix) 1.11.2
- nixpkgs: "16.09pre79453.32b7b00"

cc: @aflatter @mirdhyn

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15262
