From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/14] Steam: use native NixOS libraries instead of Steam Runtime
Date: Fri, 12 Jun 2015 01:24:03 +0000
Message-ID: <8299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8299
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This switches off steam-runtime and instead provides all needed libraries from NixOS. I've redone all dependencies anew, so some are missing now (e.g. dpkg -- why was it needed in the first place?). Steam requires some legacy dependencies which I've added, too (stripped down as much as possible).

I've also dropped `udev-145` (it wasn't even building!) and added `udev-182`, which is, to my knowledge, the last version which provides `libudev.so.0`.

That change allows us to drop ugly PulseAudio workaround and prevent other problems like this in the future, but as a price, breakages would be more often as `nixpkgs` is constantly updated (this wouldn't be a problem for stable releases, I think). Also, this change _will_ break some games, as I've specified only packages which were required to run Steam and a few games that I was able to test.

It would be nice if other Steam users would test this on their games and report any missing libraries and/or other problems. @jagajaga?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8299
base-commit: fa53fbe086d720998709428f944ef682c6944f6d
