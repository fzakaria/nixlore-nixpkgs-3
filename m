From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] buildStackProject: Set __noChroot to make it fail without sandbox
Date: Wed, 13 Nov 2019 20:29:27 +0000
Message-ID: <73362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73362
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Currently `buildStackProject` doesn't have any indication that it needs the sandbox to be disabled, leading to a hard-to-decipher error, see https://github.com/NixOS/nixpkgs/issues/32005

With this change, doing a `buildStackProject` will result in

    error: derivation '/nix/store/nk4wms3hk4mp9lc86k30vc8w44fcq0rj-foo.drv' has
      '__noChroot' set, but that's not allowed when 'sandbox' is 'true'

when attempting to build it without `--option sandbox false`

Fixes #32005

###### Things done

- [x] Made sure this error happens without disabling the sandbox

---
GitHub: https://github.com/NixOS/nixpkgs/pull/73362
base-commit: e2bad17af7dd0ac3a5b8663fc1faf16863826b42
