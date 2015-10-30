From: "datakurre" <datakurre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] darwin: pyqt4: add needed inputs
Date: Fri, 30 Oct 2015 00:06:34 +0000
Message-ID: <10705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10705
X-GitHub-Login: datakurre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Requires qt4 to be fixed for darwin, but @pikajude is working on one.

Could be that needed darwin framework could be propagated from Qt, but that could also be fixed later.

Required new impure host paths was weird, because "/usr/lib/libiconv.2.dylib" was already in impore paths for CoreServices framework (and inherited for required ApplicationServices). Possibly those should be moved there. Not sure.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10705
base-commit: 6e44f0710a1b715f8855805251c123f39d8e549e
