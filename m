From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] node: fix builds similar to sqlite3 where modules are bundled
Date: Thu, 06 Nov 2014 01:20:09 +0000
Message-ID: <4850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4850
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sqlite3 bundles node-pre-gyp. Since the tar.gz itself being installed with npm install is not patched, then also the shebang of node-pre-gyp is not patched.
The sqlite3 npm install will call node-pre-gyp binary and fail.

This commit patches shebangs of the sources and repacks the sources for `npm install`. Note that there's a special case where the source can be a directory... don't know why but I get a directory for the ghost npm, not a tgz.

Bonus for merging: going to add a ghost service for NixOS :-)

cc @svanderburg

---
GitHub: https://github.com/NixOS/nixpkgs/pull/4850
base-commit: 369febb9569bdd3ddb76d8de2db6e27441d13e9f
