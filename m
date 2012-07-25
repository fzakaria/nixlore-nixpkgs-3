From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: apr has unnecessary packages in its closure
Date: Wed, 25 Jul 2012 16:02:22 +0000
Message-ID: <70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apr installs a directory "$out/build-1" that includes a copy of libtool. This causes apr to have packages such as binutils in its closure. Deleting build-1 causes the apr-util build to fail, however.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/70
