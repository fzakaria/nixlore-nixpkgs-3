From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dockerTools.buildImage: schema upgrade
Date: Sun, 08 Dec 2019 17:50:42 +0000
Message-ID: <75275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75275
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Docker is deprecating their support of schema 2v1.
https://docs.docker.com/engine/deprecated/#pushing-and-pulling-with-image-manifest-v2-schema-1

**To Reproduce**
This is noted already at: https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/docker/default.nix#L372

**Expected behavior**
We should update the generation to produce the newer schema.

I've tested various upgrades to the dockerTools library where we expose the per-layer representation. This cuts down on repeated tar/pigz compress/decompress cycles. Large images are much faster to manage and iterate on with this style.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/75275
