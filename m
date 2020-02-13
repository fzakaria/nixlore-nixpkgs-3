From: "edef1c" <edef1c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] google-cloud-sdk: fix gsutil startup crash
Date: Thu, 13 Feb 2020 11:38:08 +0000
Message-ID: <80010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80010
X-GitHub-Login: edef1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes https://github.com/NixOS/nixpkgs/issues/79754, by removing the two places where the tests are referenced by runtime code.

There's still a bunch of chaff that we could cull left, although it won't buy us much in closure size:

    edef@vixen ~> rg -li '^(from.*tests.*import|import.*test)' (nix-build '<nixpkgs>' -A google-cloud-sdk --no-out-link) | wc -l
    63
    edef@vixen ~> du -ch (rg -li '^(from.*tests.*import|import.*test)' (nix-build '<nixpkgs>' -A google-cloud-sdk --no-out-link)) | tail -n1
    858K	total

 - [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
 - Built on platform(s)
    - [x] NixOS
    - [ ] macOS
    - [ ] other Linux distributions
 - [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
 - [x] Tested execution of all binary files (usually in `./result/bin/`)
 - [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
 - [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/80010
base-commit: f8c8f523a8f6377a3ffe42cb2228d03dad4f30b8
