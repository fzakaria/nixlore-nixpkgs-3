From: "brambuijs" <brambuijs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/sssd: wait between restarts
Date: Mon, 14 Dec 2026 09:57:58 +0000
Message-ID: <602259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602259
X-GitHub-Login: brambuijs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

sssd restarts with the default `RestartSec` (100 ms). When its `EnvironmentFile` or keytab does not exist yet at boot, the start fails with result `resources`, and the five restarts allowed by `StartLimitBurst=5` / `StartLimitIntervalSec=50s` are used up within a second. The unit ends in `start-limit-hit` and stays failed after the file appears. That is the usual situation on first boot with secrets deployed after the system is up (agenix, sops-nix, configuration management), and no directory user can log in until sssd is restarted by hand.

This sets `RestartSec=10s`, which keeps the restart rate below the start limit, so sssd keeps retrying until the file is present.

The new test `nixosTests.sssd-late-environment-file` boots without `services.sssd.environmentFile`, waits 70 s, then writes the file:
- before: `Result=start-limit-hit`, sssd stays failed
- after: sssd is active 1.6 s after the file appears

- Built on platform: x86_64-linux
- Tested: `nixosTests.sssd-late-environment-file`, `nixosTests.sssd-ldap`, `nixosTests.sssd-legacy-config`
- Fits CONTRIBUTING.md

---
GitHub: https://github.com/NixOS/nixpkgs/pull/602259
base-commit: 881c887dc294a8a6818e007410615733f3ab035b
