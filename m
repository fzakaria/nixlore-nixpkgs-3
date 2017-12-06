From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] build-support/vm: Use devtmpfs, not static device nodes
Date: Wed, 06 Dec 2017 19:29:40 +0000
Message-ID: <32390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32390
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In 2017, there is no reason to create a static /dev.

I have tested this with:
````
nix-build nixos -I nixos-config=nixos/maintainers/scripts/ec2/amazon-image.nix -A config.system.build.amazonImage
````
and
````
nix-build release.nix -A rpm_fedora25i386
````
in Nix repository.

Do @edolstra and/or @copumpkin know anything else that might be using this?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/32390
base-commit: 9d45624007d91142d503c58bb1923b435bb2438c
