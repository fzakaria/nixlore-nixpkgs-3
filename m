From: "mikroskeem" <mikroskeem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Migrate to cgroupsv2
Date: Fri, 23 Oct 2020 13:42:13 +0000
Message-ID: <73800.c715348904@nixpkgs.nixlore.dev>
In-Reply-To: <73800@nixpkgs.nixlore.dev>
References: <73800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73800#issuecomment-715348904
X-GitHub-Login: mikroskeem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One of the major blockers is indeed Docker - Docker derivation is [using](https://github.com/NixOS/nixpkgs/blob/066397c0fe3686efcbaf6505c535494e63bdc9b2/pkgs/applications/virtualization/docker/default.nix#L32) old containerd. containerd gained CGroups v2 support in release [1.4.0](https://github.com/containerd/containerd/releases/tag/v1.4.0). runc... I think in [v1.0-rc91](https://github.com/opencontainers/runc/releases/tag/v1.0.0-rc91).

However, Docker's current release (19.03.13 at the time of writing) does not seem to contain the required changes to get CGroups v2 supported. Building Docker from commit [3b9fb515ce3a39e2d9a1dcd7f094eb3ed511581d](https://github.com/docker/docker-ce/commit/3b9fb515ce3a39e2d9a1dcd7f094eb3ed511581d) gets it working (tested with setting `systemd.unified_cgroup_hierarchy=1` and `cgroup_no_v1=all` to ensure old cgroups not being present).

![image](https://user-images.githubusercontent.com/3490861/97010643-5bfef500-154e-11eb-8b1f-1cd13eaf8119.png)

Image shows crun (personal preference), but I tested with latest runc (1.0-rc92) & it worked as expected.
