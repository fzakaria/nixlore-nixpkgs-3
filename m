From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Stripping in multiple-output derivations
Date: Sun, 12 May 2013 15:40:46 +0000
Message-ID: <529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/529
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe the stripping (in fixupPhase) doesn't work as intended in mutliple-output derivations. It is **only run on $out**, not on other outputs (I wondered why the mesa's split $drivers were getting so big).

I'm not sure how to resolve this. The problem is in the default builder https://github.com/NixOS/nixpkgs/blob/master/pkgs/stdenv/generic/setup.sh, but the overall design seems to have asserted that there's only the $out output (see e.g. around the line 235).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/529
