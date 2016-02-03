From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Get rid of chromium-source
Date: Wed, 03 Feb 2016 10:47:04 +0000
Message-ID: <12794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12794
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, we first build a `chromium-source` derivation containing the unpacked Chromium source code, which is then passed to the actual Chrome build. This is very inefficient: the unpacked source tree is 1.8 GB and ~85K files. Copying these between build machines can take a very long time: for instance, the `nixos:release-15.09:tested` is currently showing two `chromium-source` builds (in the copying state) which have already taken > 22 hours. So it would be better to do whatever `chromium-source` does in the `chromium` derivation.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12794
