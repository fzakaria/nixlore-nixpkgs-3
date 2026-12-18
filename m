From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bbot: security issues < 3.1.1
Date: Fri, 18 Dec 2026 16:39:02 +0000
Message-ID: <604295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/604295
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-4081)

## [CVE-2026-155133](https://tracker.security.nixos.org/suggestions/by-id/96084) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-155133))

**2.5 LOW** | CVSS:3.1/AV:L/AC:H/PR:L/UI:R/S:C/C:L/I:N/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): Low (L)
- User Interaction (UI): Required (R)
- Scope (S): Changed (C)
- Confidentiality (C): Low (L)
- Integrity (I): None (N)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Changed (C)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): None (N)

**API tokens exposed on child-process command lines and in scan logs**
Some BBOT modules passed API tokens to the external tools they run as command-line arguments: `trajan` (`--token`, `--password`), `trufflehog` when scanning deleted forks (`--token`), and `nuclei` when an interactsh token is configured (`-itoken`). On Linux a process's command line is readable by every local user, so another account on the scanning host could read these tokens while the tool was running. BBOT also wrote these command lines to the scan's `scan.log` and `debug.log`: for every command under `-v` or `-d`, and at the default log level whenever a command failed with output on stderr. Secrets passed to BBOT itself with `-c` were likewise written to `debug.log`. Only these secrets are exposed, and only to someone with an account on the scanning host or access to the scan's logs.

### References

- https://github.com/blacklanternsecurity/bbot/security/advisories/GHSA-56fv-p9vq-7vgj (`vendor-advisory`)
- https://github.com/blacklanternsecurity/bbot/commit/3e2df2ff0602930b255d4f93e7c4e0ea3f21a21d (`patch`)

## [CVE-2026-155135](https://tracker.security.nixos.org/suggestions/by-id/96168) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-155135))

**3.8 LOW** | CVSS:3.1/AV:L/AC:L/PR:L/UI:N/S:C/C:L/I:N/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Changed (C)
- Confidentiality (C): Low (L)
- Integrity (I): None (N)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Changed (C)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): None (N)

**BBOT exposes operator credentials to other local users through the Ansible fact cache**
When BBOT installs dependencies it runs Ansible, and Ansible caches facts about the machine in BBOT's cache directory. Those facts include the environment of the BBOT process: BBOT's own settings, which it exports as `BBOT_*` variables, and every other variable in the operator's shell.

In 3.1.0 the cache file, `~/.bbot/cache/depsinstaller/ansible_artifacts/fact_cache/s1_localhost`, is created with default permissions in folders that other local accounts may be able to enter. It is not removed when the scan ends.

On a shared machine, another local account that can reach the file can read secrets belonging to the BBOT operator. These include module API keys from BBOT's configuration and anything else in the environment at the time, such as cloud credentials or `BBOT_SUDO_PASS`.

The file is only reachable if other accounts can enter every folder above it, starting with the operator's home directory. Many current Linux distributions create home directories that other accounts cannot enter. No scan target is involved.

### References

- https://github.com/blacklanternsecurity/bbot/security/advisories/GHSA-ppw6-9cw4-7w9p (`vendor-advisory`)
- https://github.com/blacklanternsecurity/bbot/commit/330c240b87eeeed85e9401c192cc9f39dfb5faf1 (`patch`)

## [CVE-2026-155134](https://tracker.security.nixos.org/suggestions/by-id/96261) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-155134))

**8.8 HIGH** | CVSS:3.1/AV:N/AC:L/PR:N/UI:R/S:U/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**RCE in gitdumper module via git partial clone lazy fetch - incomplete fix for CVE-2025-10283**
BBOT's `gitdumper` module could be made to run arbitrary commands on the scanning host by a web server exposing a crafted `.git` directory. The fix for CVE-2025-10283 replaces the downloaded `.git/config` before checkout, but `gitdumper` ran `git cat-file` on the repository before that point, and a downloaded `.git/commondir` file made git read its config from another directory instead. A config declaring a partial-clone remote with a custom `uploadpack` command makes git run that command through the shell when it looks for a missing object.

Scans that enable `gitdumper` together with `git`, as the `code-enum` preset and flag (and `kitchen-sink`) do, are affected when they reach such a server. Commands run as the user running BBOT, which is root in the official Docker images.

### References

- https://github.com/blacklanternsecurity/bbot/security/advisories/GHSA-25x8-f4w5-j53v (`vendor-advisory`)
- https://github.com/blacklanternsecurity/bbot/commit/f5d2cf26739f5940ef1d53da33b3f96fcbc7324a (`patch`)

## [CVE-2026-155136](https://tracker.security.nixos.org/suggestions/by-id/96737) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-155136))

**3.4 LOW** | CVSS:3.1/AV:N/AC:H/PR:N/UI:R/S:C/C:L/I:N/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Changed (C)
- Confidentiality (C): Low (L)
- Integrity (I): None (N)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Changed (C)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): None (N)

**gitlab_onprem sends its GitLab access token to any server that identifies itself as GitLab**
BBOT's `gitlab_onprem` module sends its configured access token to any in-scope web server that identifies itself as GitLab. The module treats a host as a self-hosted GitLab instance when a response carries an `X-Gitlab-Meta` header, then queries that host's API with the token in an `Authorization` header. Nothing ties the token to the instance it was issued for, so a server that only adds that header receives it.

The server's API response can also name another host in a group's `web_url`. BBOT then queries that host with the token as well, even though it was never a scan target. A project's `web_url` is passed on in the same way, as a repository for `git_clone` to clone.

Versions before 2.7.2 have the same behaviour in the `gitlab` module, which `gitlab_onprem` replaced.

### References

- https://github.com/blacklanternsecurity/bbot/security/advisories/GHSA-j8hx-8rwr-m96f (`vendor-advisory`)
- https://github.com/blacklanternsecurity/bbot/commit/f31a970822677d4c9cdc7a17442eb71895d95892 (`patch`)

## Affected packages

- `bbot` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+bbot+in%3Atitle))
  - 3.1.0@master
  - 2.8.6@release-26.05
  - 3.1.0@release-26.11

## Affected package maintainers

@fabaff, @robsliwi

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/604295
