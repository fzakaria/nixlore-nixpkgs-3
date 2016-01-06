From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] top-level/release.nix: make Darwin builds do more
Date: Wed, 06 Jan 2016 12:28:30 +0000
Message-ID: <12180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12180
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra is this doing what I think it is?

My intent is for `nixpkgs-unstable` to block if `git`, `mysql`, and `vim` don't build, and to ask Hydra to also try to build several other packages (all of which I verified on my own machine to work on Darwin last night).

I also added a blocking job on the full `stdenv` bootstrap from the bootstrap tools specified in make-bootstrap-tools.nix, to make it easier to notice when changes to them break everything, since we don't update them very often.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12180
base-commit: 64f85edad843b7a4d25a81fad1406e244dd083a8
