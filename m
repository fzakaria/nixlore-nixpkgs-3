From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fetchCargoTarball: sha256 depends on name
Date: Tue, 21 Apr 2020 17:50:49 +0000
Message-ID: <85703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85703
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This #85700 hash doesn't match the one in #85640. I believe this is because of the different `name`:
https://github.com/NixOS/nixpkgs/blob/c93e4cba929acd07f94e51c21fa731746848882e/pkgs/build-support/rust/fetchCargoTarball.nix#L58-L72

This doesn't seem to be a nice behaviour. I guess, this can be fixed by adding `-C "$name"` option to tar and recalculating all the hashes.

cc @bhipple

---
GitHub: https://github.com/NixOS/nixpkgs/issues/85703
