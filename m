From: "bqv" <bqv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Next-Browser fails to start with a valid D-BUS address set
Date: Sun, 15 Mar 2020 04:50:07 +0000
Message-ID: <82631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82631
X-GitHub-Login: bqv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
App fails to start.
Discussed with the developer (jmercouris / @atlas-engineer), this bug is due to the version of `lispPackages.cl-ppcre` being far older than expected, so the interface for cl-ppcre:split has changed.

**To Reproduce**
Steps to reproduce the behavior:
1. Install pkgs.next
2. Assert your environment has something similar to `DBUS_SESSION_BUS_ADDRESS=unix:abstract=/tmp/dbus-5jqEyA9hZ0,guid=53188fd8a34b6621461c79c65e6929ef` set
3. Attempt to run `next`

**Expected behavior**
Browser launched

**Screenshots**
```
Next version 1.5.0
Loading configuration from #P"~/.config/next/init.lisp"...
 <WARN> [03:46:26] next utility.lisp (setf get-default) -
  The (setf (get-default ...)) and (add-to-default-list ...) forms are deprecated.

debugger invoked on a UNKNOWN-KEYWORD-ARGUMENT in thread
#<THREAD "main thread" RUNNING {10005484C3}>:
  Unknown &KEY argument: :LIMIT

Type HELP for debugger help, or (SB-EXT:EXIT) to exit from SBCL.

restarts (invokable by number or by possibly-abbreviated name):
  0: [CONTINUE] Ignore all unknown keywords
  1: [ABORT   ] Exit from the current thread.

(STR:SPLIT "=" "DBUS_SESSION_BUS_ADDRESS=unix:abstract=/tmp/dbus-nmEmMACdtY,guid=08f16243476450baa2f5871c5e6da512" :LIMIT 2) [more]
   source: (DEFUN SPLIT (SEPARATOR S &KEY (OMIT-NULLS *OMIT-NULLS*))
             "Split s into substring by separator (cl-ppcre takes a regex, we do not)."
             (LET* ((RES (CL-PPCRE:SPLIT (CL-PPCRE:QUOTE-META-CHARS #) S)))
               (IF OMIT-NULLS
                   (REMOVE-IF (LAMBDA (IT) (EMPTY? IT)) RES)
                   RES)))
0] 1
```
**Additional context**
A local fix I have implemented is to override lispPackages as follows:
```nix
{
  nixpkgs = {
    config.packageOverrides = pkgs: {
      lispPackages = pkgs.lispPackages // {
        cl-ppcre = pkgs.lispPackages.cl-ppcre.override rec {
          version = "v2.1.1";
          src = pkgs.fetchurl {
            url = "https://github.com/edicl/cl-ppcre/archive/v2.1.1.tar.gz";
            sha256 = "1vsxv12hpzh5nz0vk0r0m915g7bai7v2iab5qpkdjj0nnxwi2qw9";
          };
        };
      };
    };
  };
}
```
**Metadata**
```yaml
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.23, NixOS, 20.09pre216896.0729b8c55e0 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.3`
 - channels(root): `"nixos-20.09pre216896.0729b8c55e0"`
 - channels(user): `"home-manager, nixpkgs-20.09pre216928.991bbef6835, nurpkgs"`
 - nixpkgs: `~/.nix-defexpr/channels/nixpkgs`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: next cl-ppcre
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/82631
