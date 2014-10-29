From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cups/sane problems for multi-functional devices
Date: Wed, 29 Oct 2014 00:52:16 +0000
Message-ID: <4711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4711
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When multi-functional device which can act both as a scanner or as a printer gets attached, its device node gets either "lp" or "scanner" owner group, and if it got the latter, CUPS can't work with this device at all. I had to manually chgrp device as a quick workaround.

That problem also bit me on Arch Linux, but then it was fixed -- I can't remember exactly how (maybe even by myself), but I suppose that though adding "cups" user to the "scanner" group or something like that (and vice versa).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/4711
