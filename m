From: "CrystalGamma" <CrystalGamma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] [RFC] ppc64le enablement
Date: Sun, 19 Aug 2018 15:27:54 +0000
Message-ID: <45340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45340
X-GitHub-Login: CrystalGamma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR enables the ppc64le architecture (and, theoretically, also Big Endian ppc64, but it's broken).

Building the ppc64le-glibc bootstrap files was successfully tested on x86-64 and ppc64le-glibc (building them on ppc64le-musl fails because of some doubly-defined symbols).
Building the ppc64le-musl bootstrap files was tested on x86-64, ppc64le-glibc and ppc64le-musl.
This obviously includes building the ppc64le-glibc and ppc64le-musl stdenv.

I have written a short roadmap/overview for what's in the pipe for NixOS/nixpkgs on POWER: https://crystalgamma.github.io/nixpkgs-prs.html .

As for this particular PR, should the changes be broken up into smaller commits or is this fine?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/45340
base-commit: ac401848013985be1c07f0e4506306902c68c7ed
