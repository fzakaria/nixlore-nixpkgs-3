From: "shosti" <shosti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Emacs daemon doesn't see SSH_AUTH_SOCK from gnupg
Date: Wed, 13 Feb 2019 21:19:17 +0000
Message-ID: <55733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55733
X-GitHub-Login: shosti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Since https://github.com/NixOS/nixpkgs/pull/48772, emacs run through `services.emacs` doesn't see `SSH_AUTH_SOCK` set by `programs.gnupg.agent.enableSSHSupport`. This is problematic because packages like magit will not use the correct SSH agent.

`SSH_AUTH_SOCK` does work correctly in 18.09; this is a regression on `master`.

### Steps to reproduce

1. Put the following in your config:

```
programs.gnupg.agent = {
  enable = true;
  enableSSHSupport = true;
}

services.emacs.enable = true;
```

2. `emacsclient -e '(getenv "SSH_AUTH_SOCK")'`

The result will be `nil`. (Note that if you start `emacs` from a shell and evaluate the above expression, the result will be correct.)


## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.20, NixOS, 19.03pre169108.36f31600749 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2`
 - channels(root): `"nixos-19.03pre169108.36f31600749"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/55733
