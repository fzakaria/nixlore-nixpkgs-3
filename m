From: "zot" <zot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Using dockerTools for Julia 1.1 includes gfortran in image
Date: Mon, 03 Jun 2019 08:09:54 +0000
Message-ID: <62588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62588
X-GitHub-Login: zot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Gfortran from this build dependency is included in the output https://github.com/NixOS/nixpkgs/blob/a0b7a7913c422a791996532b1a72aa5ddb0c3536/pkgs/development/compilers/julia/shared.nix#L122 but from what I can tell from reading the manual, it looks like nativeBuildInputs shouldn't necessarily be included in the output. Perl and Python, for instance, are not in the output. Gfortran takes up 150M.

Is this because there is not a separate derivation for `gfortran` runtime support?

At this point, I'm using a separate docker file to remove `/nix/store/*-gfortran-7.4.0` and merging the resulting layers.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/62588
