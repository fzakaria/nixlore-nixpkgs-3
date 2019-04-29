From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] codimd: 1.2.0 -> 1.4.0, repackage with yarn2nix
Date: Mon, 29 Apr 2019 15:55:48 +0000
Message-ID: <60429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60429
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(updated)

In this PR `yarn2nix` is used as a replacement for `node2nix` to package codimd, which significantly reduces the complexity of the package definition, thus reducing the overhead of package updates.

CodiMD is now packaged with nodejs-10_x.

To avoid the implication of being the only yarn2nix, I added [moretea/yarn2nix](https://github.com/moretea/yarn2nix) as `yarn2nix-moretea`. The source is simply copied to nixpkgs so that hydra is able to build packages using mkYarnPackage.

- [x] tested on x86_64-linux and aarch64-linux

---
GitHub: https://github.com/NixOS/nixpkgs/pull/60429
base-commit: 6b89e87a234cb8471aff2562e5381ebbbe6df156
