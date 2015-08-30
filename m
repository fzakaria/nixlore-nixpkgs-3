From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] makeWrapper: accept `--argv0` flag
Date: Sun, 30 Aug 2015 16:01:42 +0000
Message-ID: <9562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9562
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This flag allows setting the argv[0] parameter given to the wrapped executable, in case the new argv[0] passthrough functionality is not desired. The argv[0] parameter can be given explicitly, or the old behavior can be recovered by passing an empty argv[0], i.e. `makeWrapper --argv0 "" ...`.

This would rebuild 7514 packages.

We need this for a proper fix for a Conkeror bug. There is a workaround which I will apply if this patch is rejected from the `release-15.09` branch. If accepted, I would also merge this into master.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9562
base-commit: 986bce5d83ff97c4ec2b05dd94f054660968e27c
