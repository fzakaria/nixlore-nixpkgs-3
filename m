From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: FFmpeg through 9.1 Heap Buffer Overflow via afir Filter Partition Buffer Size Overflow
Date: Wed, 23 Dec 2026 14:44:41 +0000
Message-ID: <606463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/606463
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-4113)

## [CVE-2026-156405](https://tracker.security.nixos.org/suggestions/by-id/98010) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-156405))

**7.3 HIGH** | CVSS:4.0/AV:L/AC:H/AT:P/PR:N/UI:P/VC:H/VI:H/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): High (H)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): None (N)
- User Interaction (UI): Passive (P)
- Vulnerable System Impact Confidentiality (VC): High (H)
- Vulnerable System Impact Integrity (VI): High (H)
- Vulnerable System Impact Availability (VA): High (H)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): High (H)
- Modified Attack Requirement (MAT): Present (P)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Passive (P)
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

**FFmpeg through 9.1 Heap Buffer Overflow via afir Filter Partition Buffer Size Overflow**
FFmpeg through 9.1 contains a heap buffer overflow vulnerability in init_segment() in libavfilter/af_afir.c that allocates the partition buffers with the product of the block size and the number of partitions computed in a signed int. Attackers who supply a very long impulse response at a high sample rate to an afir filter configured with large partition sizes can make the product wrap so that an undersized buffer is allocated and later written past its end, corrupting heap memory and causing crashes or possibly code execution.

### References

- https://github.com/FFmpeg/FFmpeg
- https://code.ffmpeg.org/FFmpeg/FFmpeg/pulls/26715
- https://github.com/FFmpeg/FFmpeg/blob/n9.1/libavfilter/af_afir.c#L255
- https://github.com/FFmpeg/FFmpeg/commit/fbe56a14c9a03b6ed80a353ea335914ac66b135a

## Affected packages

- `ffmpeg` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+ffmpeg+in%3Atitle))
  - 9.0.2@master
  - 8.1.3@release-26.05
  - 9.0.2@release-26.11
- `ffmpeg_4` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+ffmpeg_4+in%3Atitle))
  - 4.4.9@master
  - 4.4.8@release-26.05
  - 4.4.8@release-26.11
- `ffmpeg_6` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+ffmpeg_6+in%3Atitle))
  - 6.1.7@master
  - 6.1.6@release-26.05
  - 6.1.6@release-26.11
- `ffmpeg_7` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+ffmpeg_7+in%3Atitle))
  - 7.1.6@master
  - 7.1.5@release-26.05
  - 7.1.5@release-26.11
- `ffmpeg_8` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+ffmpeg_8+in%3Atitle))
  - 8.1.3@master
  - 8.1.3@release-26.05
  - 8.1.3@release-26.11
- `ffmpeg_9` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+ffmpeg_9+in%3Atitle))
  - 9.0.2@master
  - 9.0.2@release-26.11
- `ffmpeg-full` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+ffmpeg-full+in%3Atitle))
  - 9.0.2@master
  - 8.1.3@release-26.05
  - 9.0.2@release-26.11
- `ffmpeg_4-full` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+ffmpeg_4-full+in%3Atitle))
  - 4.4.9@master
  - 4.4.8@release-26.05
  - 4.4.8@release-26.11
- `ffmpeg_6-full` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+ffmpeg_6-full+in%3Atitle))
  - 6.1.7@master
  - 6.1.6@release-26.05
  - 6.1.6@release-26.11
- `ffmpeg_7-full` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+ffmpeg_7-full+in%3Atitle))
  - 7.1.6@master
  - 7.1.5@release-26.05
  - 7.1.5@release-26.11
- `ffmpeg_8-full` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+ffmpeg_8-full+in%3Atitle))
  - 8.1.3@master
  - 8.1.3@release-26.05
  - 8.1.3@release-26.11
- `ffmpeg_9-full` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+ffmpeg_9-full+in%3Atitle))
  - 9.0.2@master
  - 9.0.2@release-26.11
- `ffmpeg-headless` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+ffmpeg-headless+in%3Atitle))
  - 9.0.2@master
  - 8.1.3@release-26.05
  - 9.0.2@release-26.11
- `ffmpeg_4-headless` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+ffmpeg_4-headless+in%3Atitle))
  - 4.4.9@master
  - 4.4.8@release-26.05
  - 4.4.8@release-26.11
- `ffmpeg_6-headless` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+ffmpeg_6-headless+in%3Atitle))
  - 6.1.7@master
  - 6.1.6@release-26.05
  - 6.1.6@release-26.11
- `ffmpeg_7-headless` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+ffmpeg_7-headless+in%3Atitle))
  - 7.1.6@master
  - 7.1.5@release-26.05
  - 7.1.5@release-26.11
- `ffmpeg_8-headless` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+ffmpeg_8-headless+in%3Atitle))
  - 8.1.3@master
  - 8.1.3@release-26.05
  - 8.1.3@release-26.11
- `ffmpeg_9-headless` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+ffmpeg_9-headless+in%3Atitle))
  - 9.0.2@master
  - 9.0.2@release-26.11
- `pkgsRocm.ffmpeg-full` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+pkgsRocm.ffmpeg-full+in%3Atitle))
  - 9.0.2@master
  - 8.1.3@release-26.05
  - 9.0.2@release-26.11
- `pkgsRocm.ffmpeg_8-full` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+pkgsRocm.ffmpeg_8-full+in%3Atitle))
  - 8.1.3@master
  - 8.1.3@release-26.05
  - 8.1.3@release-26.11
- `pkgsRocm.ffmpeg_9-full` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+pkgsRocm.ffmpeg_9-full+in%3Atitle))
  - 9.0.2@master

## Affected package maintainers

@Atemu, @emilazy, @jopejoe1

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/606463
