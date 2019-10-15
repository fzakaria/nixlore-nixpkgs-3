From: "robinp" <robinp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Puppeteer headless test have slightly different result depending on how nixos kvm test is triggered.
Date: Tue, 15 Oct 2019 12:35:32 +0000
Message-ID: <71181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71181
X-GitHub-Login: robinp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At this point I'm not expecting a solution as is quite specific, but if you have any ideas, would be happy to hear.

I'm bringing up a nixos-test using `testing.makeTest` from `nixpkgs/nixos/lib/testing.nix`, which runs `chromium` through a custom-packaged `puppeteer` to exercise a webpage in the same vm. It is all in headless mode, without X.

If I start up the test using `nix-build -A theTest`, there's a click expectation in the headless browser test that fails.

If I start up the test using

```
nix-build -A theTest.driver
tests=$(cat result/test-script) ./result/bin/nixos-test-driver
```
then the click expectation succeeds.

I'm somewhat puzzled - the two ways of triggering should (?) result in identical `qemu` options, but the result is consistent. Maybe there is some timing issue? But how can that be so consistent. Or some graphics setup issue? But the headless browser doesn't use graphics even (and the vms run in headless mode in both cases).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/71181
