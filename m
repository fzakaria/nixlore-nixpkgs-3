From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-unstable advanced despite timeouts in tested
Date: Thu, 27 Sep 2018 10:36:03 +0000
Message-ID: <47419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47419
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
https://hydra.nixos.org/build/82148855#tabs-constituents
https://hydra.nixos.org/job/nixos/trunk-combined/tested/latest-finished

I don't see a good reason for this behaviour, and it appears that channels can potentially bump despite massive timeouts, which could mask failures. This appears to be critical.

Of note:

- There are no non-timeout failures. I believe this might be the culprit.
- All the timeouts happened on packet-t2-4

### Steps to reproduce



## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/47419
