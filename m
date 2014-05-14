From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nix kills processes by uid in containers
Date: Wed, 14 May 2014 12:53:27 +0000
Message-ID: <2641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2641
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. Start a build in a container (tested on a non-nixos-container)
2. Start a build on the host

Result: the container build is killed with signal 9. As @edolstra says, this happens because nix kills processes of the builder by uid, and since there's no uid namespace also the container build is killed.
Changing the uids of nix build users in the container mitigates the problem.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/2641
