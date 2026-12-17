From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: containerd: security issues < 2.4.2, < 2.3.7
Date: Thu, 17 Dec 2026 10:22:31 +0000
Message-ID: <603626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/603626
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3985)

## [CVE-2026-154490](https://tracker.security.nixos.org/suggestions/by-id/95338) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-154490))

**containerd: daemon crash when pulling an image with a crafted Content-Length header**
In containerd 2.2 before 2.2.10, 2.3 before 2.3.7 and 2.4 before 2.4.2, a registry can crash the containerd daemon during an image pull when parallel layer fetch is enabled. A crafted Content-Length header in the registry's response causes an unhandled memory allocation panic. Only configurations that enable parallel layer fetch by setting concurrent_layer_fetch_buffer are affected; it is disabled by default. The crash interrupts in-flight container operations and blocks new pod startup until containerd is restarted. Running containers are not affected.

### References

- https://github.com/containerd/containerd/releases/tag/v2.3.7
- https://github.com/containerd/containerd/releases/tag/v2.4.2
- https://github.com/containerd/containerd/releases/tag/v2.2.10
- https://github.com/containerd/containerd/security/advisories/GHSA-8647-2jxj-p2rc
- https://github.com/containerd/containerd/commit/44fd201a89b74fb0f7f41b95ec4622ebd38571f0
- https://github.com/containerd/containerd/commit/70c8ae49e440c62ab1797a144ede5cd75f4b46e7
- https://github.com/containerd/containerd/commit/9621a5f9cd80984d2a821e4229b7c632e28e1dd8

## [CVE-2026-154489](https://tracker.security.nixos.org/suggestions/by-id/95559) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-154489))

**containerd: host disk exhaustion when pulling an image with an unbounded layer stream**
In containerd 2.0 before 2.0.14, 2.2 before 2.2.10, 2.3 before 2.3.7 and 2.4 before 2.4.2, an image pull writes layer data into the content store without limiting the incoming bytes to the layer's declared size before it is validated. A crafted image or a malicious registry can make containerd keep writing data to the host filesystem until the disk is full. In Kubernetes this can cause node disk pressure, make the kubelet and containerd unresponsive, and block new pod startup.

### References

- https://github.com/containerd/containerd/releases/tag/v2.3.7
- https://github.com/containerd/containerd/releases/tag/v2.4.2
- https://github.com/containerd/containerd/releases/tag/v2.0.14
- https://github.com/containerd/containerd/releases/tag/v2.2.10
- https://github.com/containerd/containerd/security/advisories/GHSA-hc94-p972-ch66
- https://github.com/containerd/containerd/commit/21fd0a996b9cf97752d28c0d98290759f7ad9732
- https://github.com/containerd/containerd/commit/5f8c507a2b01be28b825a1fb5a37a6d68c24292c
- https://github.com/containerd/containerd/commit/7f0c0b822e20abc52d21b71aa211f991a816b913
- https://github.com/containerd/containerd/commit/80885a94d1886ff98a2ea5f7c60c678fe64daaae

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
GitHub: https://github.com/NixOS/nixpkgs/issues/603626
