From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Emacs: Fix TRAMP and enable nix-mode
Date: Sat, 19 Oct 2013 19:22:19 +0000
Message-ID: <1094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1094
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After installing emacs using nix, you currently need to add these lines to get nix-mode and make TRAMP work for NixOS systems:

``` lisp
;; enable nix-mode (lazy)
(autoload 'nix-mode "nix-mode" "Major mode for editing Nix expressions." t)
(push '("\.nix\'" . nix-mode) auto-mode-alist)
(push '("\.nix.in\'" . nix-mode) auto-mode-alist)

;; make tramp work for NixOS machines
(eval-after-load 'tramp '(add-to-list 'tramp-remote-path "/run/current-system/sw/bin"))
```

This patch adds these lines to site-start, so they get executed automatically and do not have to be added by the user.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1094
base-commit: 9653d9bbbd3b3744683a78e8e822e70f61fab2e0
