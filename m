From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/release.nix: disable tests.ec2-config
Date: Tue, 18 Sep 2018 12:27:39 +0000
Message-ID: <46830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46830
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

ZHF #45960 , please backport.

This test doesn't work in a sandbox and [never succeeded in available Hydra history](https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.ec2-config.x86_64-linux/all).
It simulates an EC2 instance reconfiguring itself at runtime with userdata, which apparently needs network access. I tried to fix it by adding missing `system.extraDependencies` but was unable to get it to work entirely without  accessing the network.

This disables the test on Hydra.
It can still be run manually and succeeds with sandboxing turned off.

---
cc @copumpkin who originally wrote the test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/46830
base-commit: 96757b7181ee9e4e05f0cc1c71957475524d18ca
