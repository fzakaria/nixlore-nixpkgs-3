From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?PoDoFo_before_1.1.3_has_an_integer_overflow_in_PdfImage::getBuf?= =?utf-8?q?ferSize()_in_=E2=80=A6?=
Date: Sat, 02 Jan 2027 13:46:55 +0000
Message-ID: <610593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/610593
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2027-0036)

## [CVE-2026-162913](https://tracker.security.nixos.org/suggestions/by-id/103762) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-162913))

**7.4 HIGH** | CVSS:3.1/AV:N/AC:H/PR:N/UI:N/S:U/C:H/I:H/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): None (N)

**PoDoFo before 1.1.3 has an integer overflow in PdfImage::getBufferSize() in …**
PoDoFo before 1.1.3 has an integer overflow in PdfImage::getBufferSize() in src/podofo/main/PdfImage.cpp. The function computes the decoded image buffer size with 32-bit unsigned arithmetic (for example 4 * m_Width * m_Height for RGBA output) from the Width and Height entries of an untrusted PDF image dictionary. For a 32768x32768 image the result wraps to 0, and PdfImage::DecodeTo() resizes the output buffer to the wrapped size before decoding the image into it. This is fixed in PoDoFo 1.1.3 (commit cae99c4), which computes the size in 64-bit and caps image dimensions at 65535. (The issue was first found by the PoDoFo maintainer's own security audit and was reported independently.)

### References

- https://github.com/podofo/podofo/releases/tag/1.1.3 (`release-notes`)
- https://github.com/podofo/podofo/security/advisories/GHSA-rrqr-28rx-wvxw
- https://github.com/podofo/podofo/commit/cae99c4a7b4a45f286fcfe1e54f3319ab50a411d (`patch`)

## Affected packages

- `podofo0` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+podofo0+in%3Atitle))
  - 0.10.6@master
  - 0.10.6@release-26.11
- `podofo_0_10` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+podofo_0_10+in%3Atitle))
  - 0.10.6@master
  - 0.10.6@release-26.11

## Affected package maintainers

@kuflierl

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/610593
