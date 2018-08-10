From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gdbm: avoid a warning on Darwin
Date: Fri, 10 Aug 2018 15:58:08 +0000
Message-ID: <44875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44875
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is just to minimize rebuilds.  The actual bugfix doesn't seem to
hurry, as the function has been returning void until now, so if the int
returned isn't a meaningful value in some cases, nothing should happen
yet.

- - -
No rebuild except on Darwin (where it was failing).

_I wasn't sure when this is required on cross-compilation, so the condition might be imprecise._

---
GitHub: https://github.com/NixOS/nixpkgs/pull/44875
base-commit: 46e52576705576c5c2e88a8fc77769d1fd682a8f
