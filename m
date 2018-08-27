From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/install-grub: include child configs in grub menu
Date: Mon, 27 Aug 2018 14:29:07 +0000
Message-ID: <45345.c416245703@nixpkgs.nixlore.dev>
In-Reply-To: <45345@nixpkgs.nixlore.dev>
References: <45345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45345#issuecomment-416245703
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> On my system, test for one configuration takes roughly 45 mins. Most the time in the test is spent in the nixos-install step. Due to the turn around time, I opted for a minimal test case rather than integrating the test into installer.nix. I am running nixos in a virtualbox guest on a Windows 10 host. I dont know if this configuration is contributing to the large test runtime.

Yes it is! VirtualBox does not support nested *virtualization*, so you're getting pure *emulation* for the tests! (You're a patient individual!)

* * *

If the issue is about running the other tests, when running the tests for `installer.nix` you are not forced to run them all. Using `nix-build` on the test file, you can give an attribute name using `-A` to select *one* test to run.

```
.../nixpkgs $ nix-build nixos/tests/installer.nix -A testNameHere
```
