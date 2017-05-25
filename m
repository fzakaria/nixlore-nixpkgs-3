From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Convention for unstable package naming
Date: Thu, 25 May 2017 23:10:44 +0000
Message-ID: <26108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26108
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nixpkgs manual [says](https://nixos.org/nixpkgs/manual/#sec-package-naming):

> If a package is not a release but a commit from a repository, then the version part of the name must be the date of that (fetched) commit. The date must be in "YYYY-MM-DD" format. Also append "unstable" to the name - e.g., "pkgname-unstable-2014-09-23".

This was first added in #6539 by @jagajaga, then further refined in #17331 by @FRidh. This was enforced on `coq_HEAD` in #21822 by @rht.

I don't understand how this was chosen as the convention. In particular, I don't understand why this comment https://github.com/NixOS/nixpkgs/pull/6539#issuecomment-76030812 was not taken more into account. For software which have upcoming versions, it's better to use `"${upcoming}pre-${short commit}"` because it allows for easy comparison. `builtins.compareVersions` says: x.y < x.y.z < x.y+1pre-stuff < x.y+1, and this is pretty standard indeed.

Moreover, having the hash in the version is good for preciseness and allows to have a revision automatically picked based on the version attribute (see e.g. my update to `coq_HEAD` [here](https://github.com/Zimmi48/nixpkgs/commit/ef821469d376b395b88452318afb67ed4eaadd50#diff-f31e21359d86a923d5a2faf3601886ee)).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/26108
