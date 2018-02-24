From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: VM tests: make it possible to set the timeout
Date: Sat, 24 Feb 2018 19:13:56 +0000
Message-ID: <35484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35484
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, all tests in `nixos/lib/test-driver/Machine.pm` use a `retry` function which is fixed to a 899 second timeout. For e.g. ports checks even waiting for 10 seconds are sign of a problem.

I have copied a bit of the code into `xTimeout` functions, but I don’t know enough perl to actually refactor the code; also the interface probably shouldn’t change.

https://gitlab.techcultivation.org/Profpatsch/nixpkgs-techcultivation/commit/cbd4703feb1f3cc83b2f6ad5ea125de56cd7ac9f

cc @edolstra @aszlig

---
GitHub: https://github.com/NixOS/nixpkgs/issues/35484
