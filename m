From: "Andy-Zi" <Andy-Zi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libserdes: fix build with glibc 2.44
Date: Sun, 20 Dec 2026 11:37:43 +0000
Message-ID: <605037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605037
X-GitHub-Login: Andy-Zi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220113743.ZYjbVsRBSLqr5o-V30LyAdsOGB3Ql_52e6vVGFkx9ps@z>

Fix the name collision between libserdes’ bundled tinycthread library and glibc 2.44 when building kcat. The fix has been submitted [upstream](https://github.com/confluentinc/libserdes/pull/69), but the project seems abandoned.

Assisted-by: OpenCode (openai/gpt-6.3-astra)

## Things done

- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md), [maintainers/README.md](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md) and other READMEs.
- [x] Follows the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy).
- Built on platform:
  - [x] x86_64-linux
- Tested, as applicable:
  - [x] `nix-build --no-out-link -A libserdes -A kcat`
  - [x] `kcat -V` (Avro)
  - [ ] Ran `nixpkgs-review` on this PR.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/605037
base-commit: 4808036785c0fbdd178f11a6c381a90ec2bdda18
