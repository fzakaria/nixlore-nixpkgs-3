From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Systematize the error-prone stdenv bootstrapping dance
Date: Sat, 05 Dec 2015 16:13:04 +0000
Message-ID: <11486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11486
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, both the linux and darwin pure stdenvs need to jump through some careful error-prone hoops of build stages with different sets of `allowedRequisites` to end up with a stdenv that has no runtime dependencies on the bootstrap bundle.

We should be able to automate the logic for building that sequence of bootstrap steps by enforcing that all packages used during a stdenv build have `allowedRequisites` (or perhaps a new Nix flag called `expectedRequisites` that is supposed to be an exact bound) specified, and solving the constraints on the fly. I haven't written the actual algorithm yet, but don't expect it to be particularly computationally expensive, and it could save lots of effort when bootstrapping a new pure stdenv or maintaining one of the existing ones.

Can anyone see obvious problems with this, assuming the computation isn't too expensive?

cc @shlevy @edolstra @pikajude @vcunat who I think have dealt quite a bit with low-level stdenv stuff.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11486
