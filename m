From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dockerTools: custom pre- and post-procesing for docker images
Date: Mon, 23 Oct 2017 14:01:49 +0000
Message-ID: <30725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30725
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently docker images are built as .tar archives. I'd like to compress them after build (and decompress in next `buildImage`) before storing to `/nix/store`, because disk space can inflate fast when I have many images around. For this I'd like `dockerTools.buildImage` to support:

- `postProcess` argument (for example, `${pkgs.gzip}/bin/gzip -1 $image`)
- `preProcess` argument (for example, `tar -tzf $image && ${pkgs.gzip}/bin/gunzip $image`)

Main benefits are reduce store size (and therefore network transfers) and less problems with https://github.com/NixOS/nix/issues/358

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30725
