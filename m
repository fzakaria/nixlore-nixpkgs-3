From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] firefox: 74.0.1 -> 75.0 and related updates
Date: Tue, 07 Apr 2020 10:42:55 +0000
Message-ID: <84584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84584
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This updates firefox to the latest stable version.

Firefox sadly doesn't allow using a system sqlite database anymore. They removed the option from this version of the release. At least that means the backports will be easier for us…

I had to bump the libvpx version to the 1.8 branch as that is what they require now. I did introduce it as a dedicated attribute for now as it breaks building the ESR release of Firefox and likely others as well. In the long term I'd like to swap the arguments (the newest/latest one being libvpx and the old one only being used where it makes sense). Given the potential impact of that change (and that we've to rebuild everything that depends on libvpx) that is an effort for a dedicated PR.

Note the previous attempts of updating libvpx was discussed in #60826.


Pre-Release-Changelog: https://raw.githubusercontent.com/mozilla/release-notes/master/releases/firefox-75.0-release.json


###### Things done
Firefox:
- [X] Tested on NixOS x86_64-linux
- [X] Tested on NixOS aarch64-linux

Firefox-esr:
- [x] Tested on NixOS x86_64-linux
- [x] Tested on NixOS aarch64-linux

---
GitHub: https://github.com/NixOS/nixpkgs/pull/84584
base-commit: 230b54c3cb446561636e8b997d070c567c3cc6ec
