From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/tests/chromium: test stalls and times out frequently
Date: Fri, 27 Apr 2018 23:33:34 +0000
Message-ID: <39632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39632
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Whenever we win the `chromium` hydra build lottery :smile: (see #39476), there still a good chance that the corresponding NixOS test gets stuck and blocks the channel:
https://hydra.nixos.org/job/nixos/release-18.03/nixos.tests.chromium.x86_64-linux
(similar on master)

I'm looking at the test and will try to improve it incrementally.

However, this and many other GUI-based tests probably need a redesign soon. Simulating keypresses to X11 windows via the `qemu` monitor or `xdotool` doesn't seem reliable enough on Hydra.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/39632
