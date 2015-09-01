From: "ragnard" <ragnard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rkt: Don't download stage1 image during build (fixes hydra build).
Date: Tue, 01 Sep 2015 09:12:49 +0000
Message-ID: <9589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9589
X-GitHub-Login: ragnard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The rkt build process requires a stage1 image. By default it will try
and download one with wget from coreos.com during the build. This change
explicitly downloads the image using `fetchurl`, verifying checksum,
then passes that to the build using appropriate configure flag.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9589
base-commit: dbc6c2be3f8281d794de87651e2e2c27c48b6b42
