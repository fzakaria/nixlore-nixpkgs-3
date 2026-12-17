From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cosign: legacy attestation payload case confusion lets verify-attestation evaluate unsigned content
Date: Thu, 17 Dec 2026 09:37:16 +0000
Message-ID: <603607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/603607
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3979)

## [CVE-2026-154345](https://tracker.security.nixos.org/suggestions/by-id/95563) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-154345))

**5.5 MEDIUM** | CVSS:3.1/AV:L/AC:L/PR:N/UI:R/S:U/C:N/I:H/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): High (H)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): None (N)

**Cosign: legacy attestation payload case confusion lets verify-attestation evaluate unsigned content**
In cosign 3.x before 3.1.6 and cosign 2.x before 2.6.6, attestations stored in the legacy format (an .att tag named after the image digest) were decoded twice with different JSON rules. The signature and subject checks decoded the DSSE envelope into a struct, where Go's encoding/json matches field names case-insensitively and keeps the last matching key. The predicate type check (--type), the CUE or Rego policy evaluation (--policy) and the printed output decoded the same bytes into a map and read the exact key "payload". An envelope that holds both "payload" and "Payload" was therefore verified on one value and evaluated on the other. An attacker who can change the content of an image's repository in the registry, but does not have the signing key, can make cosign verify-attestation with --key, --type and --policy succeed on attestation content that was never signed, for any image that has at least one DSSE envelope signed by that key. When no new-format bundle is found, verify-attestation falls back to the legacy format, so an envelope taken from a new-format bundle, including the one written by cosign sign, can be used. A matching transparency log entry can be created with only the public key. The new bundle verification path is not affected.

### References

- https://github.com/sigstore/cosign/pull/5252
- https://github.com/sigstore/cosign/releases/tag/v2.6.6
- https://github.com/sigstore/cosign/releases/tag/v3.1.6
- https://github.com/sigstore/cosign/security/advisories/GHSA-m887-h3mp-ww97
- https://github.com/sigstore/cosign/commit/73b95f67cd77ffd12329d0273949289f48fa5285
- https://github.com/sigstore/cosign/commit/9ad6085aa3b325127f3caa79fc5b17a46601ecac

## Affected packages

- `cosign` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+cosign+in%3Atitle))
  - 3.1.6@master
  - 3.1.3@release-26.05
  - 3.1.6@release-26.11

## Affected package maintainers

@developer-guy, @06kellyjac, @LeSuisse

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/603607
