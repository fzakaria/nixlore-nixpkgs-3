From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/tests/lightdm: Fix waiting for the login to succeed
Date: Sat, 15 Aug 2015 14:29:49 +0000
Message-ID: <9263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9263
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently the lightdm test detects a successful login by OCR'ing the
screen and searching for the clock widget's text.  Since the last
IceWM update (commit bdd20ced), either the font or the colors of the
clock changed such that the OCR doesn't pick it up anymore:
http://hydra.nixos.org/build/24748219 (BTW, a timeout of 10 hours 
sounds a bit excessive).

Instead, just look for a matching (root) window title, e.g.
"IceWM 1.3.9 (Linux/i686)"

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9263
base-commit: 7cd6b3cf7666455319769ff7c863ab8a08a1720e
