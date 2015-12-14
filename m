From: "glaebhoerl" <glaebhoerl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: The zip package is built without unicode support
Date: Mon, 14 Dec 2015 12:27:07 +0000
Message-ID: <11704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11704
X-GitHub-Login: glaebhoerl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Paths with an 'ő' character in them are truncated, and if I run it with `--unicode UTF8`, it reports that this option is not available.

I would be happy to contribute a patch, if I can, but I would like someone to walk me through the process -- chiefly how to build the package, experiment, and test my changes. I tried following https://nixos.org/wiki/Create_and_debug_nix_packages, but after the point where I've opened a development shell for the `zip` package, when I tried running the various build phases as described, they didn't work as-is, rather I needed to manually `cd` into directories, `chmod +x configure`, and `checkPhase` didn't work any way I tried, which makes me suspect I must've been doing something wrong.

(cc @spacefrogg)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11704
