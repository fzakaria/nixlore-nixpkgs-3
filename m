From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-prefetch-zip fails moving files up
Date: Mon, 19 Jan 2015 12:54:31 +0000
Message-ID: <5851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5851
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @cstrahan.

Moving files one directory up (https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/fetchzip/nix-prefetch-zip#L130) may fail if one of the files has the same name as the parent directory.

E.g., applied to http://www.lix.polytechnique.fr/coq/pylons/contribs/files/ABP/v8.4/ABP.tar.gz, nix-prefetch-zip fails with:
mv: cannot move ‘/tmp/tmp.iF77nPUttb/unpacked/ABP.tar.gz/ABP/ABP’ to ‘/tmp/tmp.iF77nPUttb/unpacked/ABP.tar.gz/ABP’: Directory not empty

---
GitHub: https://github.com/NixOS/nixpkgs/issues/5851
