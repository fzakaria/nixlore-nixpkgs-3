From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Fix R expressions when packages are updated
Date: Tue, 08 Jul 2014 01:10:51 +0000
Message-ID: <3208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3208
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The CRAN archive has a directory structure that shifts the location of tarballs when a new version is released.  Currently the R package derivation does not check the archive for tarballs and consequently whenever a CRAN package is updated all the dependent build expressions break.  This patch adds the archive to the list of sources so older versions can be found, and removes a problematic mirror.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3208
base-commit: 682aadfc913d2091edc9ffdf8547c16c518f6051
