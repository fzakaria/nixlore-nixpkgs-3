From: "mjhoy" <mjhoy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: emacs25pre test suite failures
Date: Mon, 29 Feb 2016 14:52:41 +0000
Message-ID: <13573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13573
X-GitHub-Login: mjhoy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Basic info

> Kernel: Linux nixos 4.4.2 #1-NixOS SMP Wed Feb 17 20:31:25 UTC 2016 x86_64 GNU/Linux
> 
> System: 16.03pre77568.40c586b (Emu)
> 
> Nix version: nix-env (Nix) 1.11.2
> 
> Nixpkgs version: "16.03pre77568.40c586b"
## Describe your issue here

When adding `emacs25pre` to `environment.systemPackages` and running `nixos-rebuild switch`, emacs 25 builds and fails with 4 unexpected TRAMP mode test errors:

```
4 unexpected results:
   FAILED  tramp-test32-utf8
   FAILED  tramp-test32-utf8-with-ls
   FAILED  tramp-test32-utf8-with-perl
   FAILED  tramp-test32-utf8-with-stat
```

The full output contains null bytes and weird control characters that don't let me paste this into a gist easily. Is that part of the test or indicative of the problem?

cc @jwiegley

---
GitHub: https://github.com/NixOS/nixpkgs/issues/13573
