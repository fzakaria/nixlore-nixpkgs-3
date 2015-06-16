From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] goPackages: grpc: fix dependencies so that grpc builds
Date: Tue, 16 Jun 2015 19:41:42 +0000
Message-ID: <8362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8362
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-build -A pkgs.goPackages.grpc` failed to build. This also happens on Hydra: https://hydra.nixos.org/build/22490000/nixlog/1/tail-reload

I had some trouble solving this issue, since adding `gcloud-golang` as a buildInput of `grpc` would cause recursion (gcloud-golang already depends on grpc). `grpc` only needs `google.golang.org/cloud/compute/metadata`, which does not depend on `grpc`, so I made a similar package with only this sub-package in it.

Let me know if there is a better way to solve this.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8362
base-commit: f8df92efbe5a99d4f5e196d5d548917c3ef062e0
