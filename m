From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: LibVNCServer through 0.9.15 Heap Buffer Overflow via Stale Scaled Framebuffer Cache
Date: Sat, 02 Jan 2027 13:44:57 +0000
Message-ID: <610575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/610575
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2027-0018)

## [CVE-2026-162669](https://tracker.security.nixos.org/suggestions/by-id/103242) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-162669))

**7.7 HIGH** | CVSS:4.0/AV:N/AC:H/AT:P/PR:L/UI:N/VC:H/VI:H/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): High (H)
- Vulnerable System Impact Integrity (VI): High (H)
- Vulnerable System Impact Availability (VA): High (H)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Attack Requirement (MAT): Present (P)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): High (H)
- Modified Vulnerable System Impact Integrity (MVI): High (H)
- Modified Vulnerable System Impact Availability (MVA): High (H)
- Modified Subsequent System Impact Confidentiality (MSC): Negligible (N)
- Modified Subsequent System Impact Integrity (MSI): Negligible (N)
- Modified Subsequent System Impact Availability (MSA): Negligible (N)
- Safety (S): Not Defined (X)
- Automatable (AU): Not Defined (X)
- Recovery (R): Not Defined (X)
- Value Density (V): Not Defined (X)
- Vulnerability Response Effort (RE): Not Defined (X)
- Provider Urgency (U): Not Defined (X)
- Confidentiality Req. (CR): Not Defined (X)
- Integrity Req. (IR): Not Defined (X)
- Availability Req. (AR): Not Defined (X)
- Exploit Maturity (E): Not Defined (X)

**LibVNCServer through 0.9.15 Heap Buffer Overflow via Stale Scaled Framebuffer Cache**
LibVNCServer through 0.9.15 contains a heap-based buffer overflow in server-side scaling because rfbNewFramebuffer() does not invalidate cached scaled screens reused by rfbScalingFind(). Clients requesting scaling via SetScale or PalmVNCSetScaleFactor can trigger out-of-bounds writes in rfbScaledScreenUpdateRect() after framebuffer format changes, crashing the server or executing code.

### References

- [GitHub Security Advisory (GHSA-8hxq-pj3x-c2pj)](https://github.com/LibVNC/libvncserver/security/advisories/GHSA-8hxq-pj3x-c2pj) (`vendor-advisory`, `exploit`)
- https://github.com/LibVNC/libvncserver/commit/f0f6ee768e5af99c6b55571e003bc0c5bb531317 (`patch`)
- https://github.com/LibVNC/libvncserver/blob/LibVNCServer-0.9.15/src/libvncserver/scale.c#L135-L256 (`technical-description`)
- https://github.com/LibVNC/libvncserver/blob/LibVNCServer-0.9.15/src/libvncserver/scale.c#L340-L350 (`technical-description`)
- https://github.com/LibVNC/libvncserver/blob/LibVNCServer-0.9.15/src/libvncserver/main.c#L1071-L1151 (`technical-description`)
- [VulnCheck Advisory: LibVNCServer through 0.9.15 Heap Buffer Overflow via Stale Scaled Framebuffer Cache](https://www.vulncheck.com/advisories/libvncserver-through-0.9.15-heap-buffer-overflow-via-stale-scaled-framebuffer-cache) (`third-party-advisory`)

## Affected packages

- `libvncserver` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+libvncserver+in%3Atitle))
  - 0.9.15@master
  - 0.9.15@release-26.11

## Affected package maintainers

@7c6f434c

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/610575
