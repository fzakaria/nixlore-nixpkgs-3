From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: containerd CRI plugin: mount and snapshot leak when container checkpoint restore fails
Date: Thu, 17 Dec 2026 12:39:24 +0000
Message-ID: <603744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/603744
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-4068)

## [CVE-2026-154488](https://tracker.security.nixos.org/suggestions/by-id/95581) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-154488))

**containerd CRI plugin: mount and snapshot leak when container checkpoint restore fails**
In containerd 2.2 before 2.2.10 and 2.3 before 2.3.7 on Linux, the CRI plugin leaks read-only mounts and pinned snapshots when restoring a container from a checkpoint image fails. Repeatedly creating containers from a checkpoint image with malformed metadata, or with a base image that cannot be pulled, can exhaust the host mount table and disk space. In Kubernetes this can prevent containerd and the kubelet from pulling images or starting new pods on the node. containerd 2.4 does not support restore through the CRI plugin and is not affected.

### References

- https://github.com/containerd/containerd/releases/tag/v2.3.7
- https://github.com/containerd/containerd/releases/tag/v2.2.10
- https://github.com/containerd/containerd/security/advisories/GHSA-5p7c-hggf-c748
- https://github.com/containerd/containerd/commit/2e17e62e2c1559489ce12489e7aa11e697e9e6ce
- https://github.com/containerd/containerd/commit/c3b7534edc4a508b78c15ac97bd78acdd8d128fe

## Affected packages

- `containerd` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+containerd+in%3Atitle))
  - 2.4.1@master
  - 2.3.3@release-26.05
  - 2.4.1@release-26.11

## Affected package maintainers

@getchoo, @vdemeester

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/603744
