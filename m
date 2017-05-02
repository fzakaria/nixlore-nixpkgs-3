From: "matejc" <matejc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/25] kubernetes: 1.5.6 -> 1.7.1
Date: Tue, 02 May 2017 05:08:22 +0000
Message-ID: <25426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25426
X-GitHub-Login: matejc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

done:

- addon manager 
- dns as addon (kubedns is not available in the kubernetes pkg anymore)
- dashboard addon
- node taints (to support unscedulable, which is true on master-only nodes)
- add storage backend option
- add RBAC
- flannel integration
- basic singlenode/multinode tests

TODO:
- per service kubelet config (waiting for pr by @offlinehacker)
- better cert generation using cfssl(waiting for pr by @offlinehacker)
- support for seeding of docker images(dockerPullImage)
- e2e tests

Note: deployed on @gatehubnet test cluster on hetzner, so far work ok

---
GitHub: https://github.com/NixOS/nixpkgs/pull/25426
base-commit: cc7b771fcfd13a78c858e68c78d58029c01fc2a3
