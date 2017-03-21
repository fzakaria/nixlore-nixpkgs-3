From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] wordpress: replace the dbPassword option with dbPasswordFile
Date: Tue, 21 Mar 2017 00:07:46 +0000
Message-ID: <24146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24146
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We shouldn't force users to store passwords in the world-readable Nix store so this commit replaces the `dbPassword` option with `dbPasswordFile` which should be set to a file that contains the wordpress DB password. Users can then provision this file however they want, either by storing it unsafely in the Nix store using `pkgs.writeTextFile` or safely using something like [nixops key management](https://nixos.org/nixops/manual/#idm140737318306400). 

It would be great if this can also be cherry-picked on `release-17.03`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/24146
base-commit: 3878242ed0984b546ef5d23fe5f7fa224d691b2a
