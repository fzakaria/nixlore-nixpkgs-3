From: "puffnfresh" <puffnfresh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] chromium: include WideVine patch to get NetFlix
Date: Sat, 17 Oct 2015 21:20:05 +0000
Message-ID: <10444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10444
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some reason it's more involved than just setting gyp configuration,
we also have to set some definitions in widevine_cdm_version.h according
to the comments left in the file. Arch Linux does this already and so we
should probably just use the patch they created while getting Netflix to
work:

https://code.google.com/p/chromium/issues/detail?id=429452#c16

---

This fixes #8479 and lets us play Netflix and YouTube paid content with Chromium! :fireworks:

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10444
base-commit: 68087185e36ea4d3b1bf2cb7ccdaebb7d72d31d1
