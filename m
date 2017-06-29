From: "vmandela" <vmandela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: emacs-ycmd test failures
Date: Thu, 29 Jun 2017 02:16:03 +0000
Message-ID: <26944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26944
X-GitHub-Login: vmandela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I have been unable to get emacs-ycmd code completion to work in emacs. YouCompleteMe which uses the same underlying ycmd package works with vim. So I tried running the emacs-ycmd test suite and am seeing test failures.

### Steps to reproduce

~~~
nix-shell -p emacs ycmd python
git clone git@github.com:abingham/emacs-ycmd.git
cd emacs-ycmd
make deps # assuming cask is already installed
make YCMDPATH=$(which ycmd) test
~~~

Test output is below

~~~
 passed  30/72  company-ycmd-test-remove-self-from-function-args
   passed  31/72  company-ycmd-test-remove-template-args-from-function-args
REQUEST [error] Error (error) while connecting to http://127.0.0.1:44123/load_extra_conf_file.
REQUEST [error] Error (error) while connecting to http://127.0.0.1:44123/event_notification.
Load YCMD extra conf /home/a0393778/p-code/emacs-ycmd/test/resources/.ycm_extra_conf.py? (y or n) n
REQUEST [error] Error (error) while connecting to http://127.0.0.1:44123/event_notification.
ERROR: No .ycm_extra_conf.py file detected, so no compile flags are available. Thus no semantic support for C/C++/ObjC/ObjC++. Go READ THE DOCS *NOW*, DON'T file a bug report.
Test flycheck-ycmd-test-error backtrace:
  flycheck-ert-should-errors((3 15 error "expected ';' at end of decla
  apply(flycheck-ert-should-errors (3 15 error "expected ';' at end of
  flycheck-ert-should-syntax-check("test-error.cpp" flycheck-ycmd-test
~~~

## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...) - `17.03.1395.9b948ea439 (Gorilla)`

* Nix version: (run `nix-env --version`) - nix-env (Nix) 1.11.11
* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`) - 17.03.1395.9b948ea439
* Sandboxing enabled: (run `grep build-use-sandbox /etc/nix/nix.conf`) - No

---
GitHub: https://github.com/NixOS/nixpkgs/issues/26944
