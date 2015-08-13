From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libreoffice: improvements.
Date: Thu, 13 Aug 2015 12:32:39 +0000
Message-ID: <9232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9232
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Icons no longer missing (fix #5509).

In `*.desktop` files:
-  Replaced absolute path to the the store by the program name.
  
  This is so that files can be dragged elsewhere by the user
  (e.g.: desktop, bar) and still work after upgrade + garbage
  collection and can be shared between machines.
-  Replace program name `soffice` by program name `libreoffice`
  so that we're sure the desktop file really refers to our
  package's binary and not start office or open office.

Add the possibility of building without the help. This build is
not modular and take a really long time to complete so I want
a mean of improving shortcuts without having to rebuild the
whole thing (see #899). A wrapper script is the next step.

Tested (build and ran the program) with `en_US` only and
without the help module.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9232
base-commit: 6f19418b654b440f9b7e40fa898f3681f51bca0d
