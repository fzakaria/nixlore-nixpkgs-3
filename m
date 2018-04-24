From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/tests/keymap: improve keymap tests
Date: Tue, 24 Apr 2018 09:33:12 +0000
Message-ID: <39400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39400
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Fix #39330.  Simplify tests, prevent timeouts and non-deterministic hydra failures.
Hopefully this will stabilize the tests on hydra - let's try and see.

Please backport to 18.03 because failing keymap tests have delayed the channels there as well.

###### Things done

- Simplify and redesign test logic: a single reader script now waits for all test characters to be typed (previously, a new reader script was started on the guest for each character)
- Improve host-guest synchronization to reduce waiting and timeout risks
- Xorg test: wait for xterm window to open (`waitForWindow()`)
- Xorg test: use `xdotool` to make sure xterm has focus (from #33719, thanks @srhb)
- Add some logging to help future debugging
- Verify that all 6 keymap tests pass locally, even when run in parallel with high CPU load (since I don't own a hydra simulator :grinning:)

###### Things that could be done later

- Flatten test data sets  - I chose to keep test data unchanged for now and have nix flatten it
- Add a standard synchronization mechanism to the test framework; having to sync by creating and waiting for marker files is a pain and error-prone, and everyone rolls their own...

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/39400
base-commit: 62529a693b137c0ea7c1805a6f83205b408fd748
