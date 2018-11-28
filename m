From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] Fix breaking changes to make-derivation
Date: Wed, 28 Nov 2018 18:56:26 +0000
Message-ID: <51183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51183
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

A few breaking changes have been introduced to make-derivation recently. IMO make-derivation shouldn't ever change in what it accepts from release to release. There's too many places where this is used both internally and externally.

So this restores a few things:

- Automatic adding host suffixes to name when a cross system exists. This should not happen with simple things like ```substituteAll``` where ```name``` is often used for things like binary names. Try cross compiling nixos-install for example.
- Don't assert when version is set but pname isn't. Again lots of places use ```substituteAll``` and the ```version``` attr. No reason to assert here.
- Don't assert when separateDebugInfo is on and we aren't on Linux. While the separate debug info only works on Linux, that doesn't mean that non-Linux stuff is "broken". You just can't generate debug outputs in this way.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/51183
base-commit: 5987c5c694f3910e308beda967192cccf9a63610
