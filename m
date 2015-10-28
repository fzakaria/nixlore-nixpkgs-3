From: "dalaing" <dalaing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] emacs: fix for AppKit detection on Darwin
Date: Wed, 28 Oct 2015 11:28:13 +0000
Message-ID: <10666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10666
X-GitHub-Login: dalaing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Emacs wasn't building, because it couldn't detect `AppKit/AppKit.h`.

It turned out it could find the header, but the configure check was relying on some things that were brought in by `cf-private`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10666
base-commit: d60718d57a55191bd21c5263b65c313381860fbe
