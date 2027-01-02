From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: musl: security issues < 1.2.7
Date: Sat, 02 Jan 2027 13:41:18 +0000
Message-ID: <610572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/610572
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2027-0015)

## [CVE-2026-162325](https://tracker.security.nixos.org/suggestions/by-id/103233) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-162325))

**6.6 MEDIUM** | CVSS:3.1/AV:N/AC:H/PR:H/UI:N/S:U/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): High (H)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): High (H)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**CVE Program Container**
musl libc before 1.2.7 accepts Netlink packets without performing nl_pid and MSG_TRUNC checks, which may (for example) allow CAP_NET_ADMIN processes to write to unintended memory locations and change a program's flow of control, when getifaddrs or if_nameindex is called.

### References

- https://musl.libc.org (`product`)
- https://github.com/pizlonator/fil-c/pull/424
- https://www.openwall.com/lists/musl/2026/12/30/1 (`vendor-advisory`)
- https://www.openwall.com/lists/oss-security/2026/12/30/3 (`vendor-advisory`)

## [CVE-2026-162324](https://tracker.security.nixos.org/suggestions/by-id/103404) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-162324))

**8.1 HIGH** | CVSS:3.1/AV:N/AC:H/PR:N/UI:N/S:U/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**CVE Program Container**
musl libc before 1.2.7, when an untrusted regular expression is used with regcomp, has multiple integer overflows, possibly leading to incorrect allocation sizes and out-of-bounds heap writes. NOTE: this issue exists because of an incomplete fix for CVE-2026-107891 that did not consider a certain "n=2048, k=512" case.

### References

- https://musl.libc.org (`product`)
- https://github.com/pizlonator/fil-c/pull/424
- https://www.openwall.com/lists/oss-security/2026/12/30/2 (`vendor-advisory`)

## Affected packages

- `musl` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+musl+in%3Atitle))
  - 1.2.6@master
  - 1.2.6@release-26.11
- `minimal-bootstrap.musl` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+minimal-bootstrap.musl+in%3Atitle))
  - 1.2.6@master
  - 1.2.6@release-26.11
- `minimal-bootstrap.musl-tcc` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+minimal-bootstrap.musl-tcc+in%3Atitle))
  - 1.2.6@master
  - 1.2.6@release-26.11
- `minimal-bootstrap.musl-static` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+minimal-bootstrap.musl-static+in%3Atitle))
  - 1.2.6@master
  - 1.2.6@release-26.11
- `minimal-bootstrap.musl-headers` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+minimal-bootstrap.musl-headers+in%3Atitle))
  - 1.2.6@master
  - 1.2.6@release-26.11
- `minimal-bootstrap.musl-tcc-intermediate` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+minimal-bootstrap.musl-tcc-intermediate+in%3Atitle))
  - 1.2.6@master
  - 1.2.6@release-26.11

## Affected package maintainers

@06kellyjac, @Gskartwii, @siraben, @emilytrau, @Ericson2314, @thoughtpolice, @pyrox0, @alejandrosame

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/610572
