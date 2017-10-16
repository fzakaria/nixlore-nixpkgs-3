From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/compton: default to xrender backend
Date: Mon, 16 Oct 2017 22:55:05 +0000
Message-ID: <30486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30486
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Currently the compton backend defaults to `glx`. A user reported me that this can cause weird glitches on some graphic cards. Moreover both the man page and the Compton documentation says `xrender` is the default backend and this can be confusing.

I set the backend back to `xrender` and also improved the checks on numeric values.

###### Things done

- [x] Tested using a NixOS virtual machine
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/30486
base-commit: 2a036ca1a5eafdaed11be14d14a91c3b24508379
