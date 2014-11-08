From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GnuPG 2.0 and 2.1 incompatibilities
Date: Sat, 08 Nov 2014 10:12:30 +0000
Message-ID: <4888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4888
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Commit 850da1803ffd3fb3d140983814a7d7523f537bba from @wkennington updated the default version of the GNU Privacy Guard a.k.a. GPG to version 2.1. Unfortunately, this update broke the gpg-related tests of `git-annex`, http://hydra.cryp.to/build/237307/nixlog/1/raw, apparently because there is some subtle change in the behavior of the GPG 1.x compatibility layer (git-annex relies on `gnupg1compat` rather than using gpg2 directly).

To remedy that issue, I fixed `gpg1compat` to use version 2.0 in 4c84621a7f55a6b1f64c391b64e0206195d65b6f. This is no good solution, unfortunately, because now people who rely on `gnupg1' end up having a version of GnuPG 2.0 in their profile that cannot talk to the gpg-agent  from version 2.1, which happens to be the one that's installed in the system by default.

In it's current state, gpg1 does not work reliably in NIxOS. To work around this issue, I would suggest that we revert to version 2.0 until we've had time to figure out what exactly has changed between versions 2.1 and 2.0 and why this affects `gpg1compat`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/4888
