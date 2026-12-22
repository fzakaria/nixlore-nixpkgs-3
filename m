From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] samba: 4.25.1 -> 4.25.4
Date: Tue, 22 Dec 2026 05:30:37 +0000
Message-ID: <605862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605862
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222053037.gL_6GCa4ASIbqmBnBCBL_6U7_wO7NIn9LUV3GlNlj7o@z>

This addressing 23 CVEs, including three CVSS 9.8 vulnerabilities:
   - CVE-2026-120972: SMB session reauthentication user impersonation from anonymous sessions
   - CVE-2026-125632: Unauthenticated `svcctl` RPC heap disclosure
   - CVE-2026-135113: Pre-auth heap overflow in AD DC LDAP server

Changelogs:
- https://www.samba.org/samba/history/samba-4.25.2.html
- https://www.samba.org/samba/history/samba-4.25.3.html
- https://www.samba.org/samba/history/samba-4.25.4.html

Fixes CVE-2026-120377, CVE-2026-110538, CVE-2026-120378, CVE-2026-120972, CVE-2026-125627, CVE-2026-125628, CVE-2026-125635, CVE-2026-126983, CVE-2026-120375, CVE-2026-125632, CVE-2026-125636, CVE-2026-135112, CVE-2026-135113, CVE-2026-135115, CVE-2026-142144, CVE-2026-142145, CVE-2026-142146, CVE-2026-142147, CVE-2026-142149, CVE-2026-151236, CVE-2026-154252, CVE-2026-154253, CVE-2026-154254

- Includes #593431 (required by Samba >= 4.25.2). closes https://github.com/NixOS/nixpkgs/pull/593431
- 4.25.3 removes SMB 3.1.1 `AES-128-GMAC` signing (CVE-2026-126983).
- 26.11 backport needs #605902.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`.
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/605862
base-commit: 273c9465faa2bade76d4fc75cd900dd5a93a6938
