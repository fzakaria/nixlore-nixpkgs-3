From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos.tests.installer.simpleUefiSystemdBoot.x86_64-linux is broken
Date: Thu, 06 Feb 2020 02:36:42 +0000
Message-ID: <79304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79304
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Test [`nixos.tests.installer.simpleUefiSystemdBoot.x86_64-linux`](https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.installer.simpleUefiSystemdBoot.x86_64-linux) is broken on Master

**To Reproduce**
Steps to reproduce the behavior:
1. `nix build -f nixos/release.nix tests.installer.simpleUefiSystemdBoot.x86_64-linux`

**Expected behavior**
For the test to pass

**Additional context**
I've bisected the problem to this commit:
```
[27dfbd55f82d0bfd4ed73fcae5557ef0f6fdbe07] rsyslog: 8.1911.0 -> 8.2001.0
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/79304
