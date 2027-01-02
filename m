From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?lib/lz4frame.c_in_LZ4_1.11.x_before_1.12.0_can_have_an_LZ4F=5Fc?= =?utf-8?q?ompressUpdate_=E2=80=A6?=
Date: Sat, 02 Jan 2027 13:46:05 +0000
Message-ID: <610591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/610591
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2027-0034)

## [CVE-2026-162930](https://tracker.security.nixos.org/suggestions/by-id/103750) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-162930))

**7.0 HIGH** | CVSS:3.1/AV:L/AC:H/PR:L/UI:N/S:U/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**lib/lz4frame.c in LZ4 1.11.x before 1.12.0 can have an LZ4F_compressUpdate …**
lib/lz4frame.c in LZ4 1.11.x before 1.12.0 can have an LZ4F_compressUpdate out-of-bounds heap write when LZ4F_compressBegin_usingDict is called with an invalid frameInfo.blockMode value in preferences (e.g., a call with blockMode of 2 and autoFlush of 0). This is arguably the library's responsibility because the compression API did validate the value in one field of the same preferences structure, and returned an error code for an invalid value. Also, the library did define the LZ4F_ERROR_blockMode_invalid error code, but had only used that code during decompression (not compression) calls. Therefore, a caller could reasonably expect that a blockMode of 2 should be resulting in an error message, not corrupting the heap. However, note that the to-be-compressed data cannot cause the corruption; the caller must be able to provide a compression preference. The commit introducing the corruption was d6db686.

### References

- https://lz4.org (`product`)
- https://github.com/lz4/lz4/pull/2195 (`issue-tracking`)
- https://github.com/lz4/lz4/releases/tag/v1.12.0 (`release-notes`)
- https://github.com/lz4/lz4/commit/89874df366bae716821f09e6a3494a4e9445e5af (`patch`)
- https://github.com/lz4/lz4/commit/d6db686cdb20db6d77c20907503782720006d298 (`product`)

## Affected packages

- `lz4` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+lz4+in%3Atitle))
  - 1.11.1@master
  - 1.10.0@release-26.11

## Affected package maintainers

@tobim

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/610591
