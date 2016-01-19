From: "hrdinka" <hrdinka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] Refactor NSD service and update to 4.1.7
Date: Tue, 19 Jan 2016 21:57:20 +0000
Message-ID: <12487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12487
X-GitHub-Login: hrdinka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a follow up to https://github.com/NixOS/nixpkgs/pull/11679 and https://github.com/NixOS/nixpkgs/pull/10991. It contains commits from both PRs and makes them obsolete.

This patchset contains the following changes:
- update NSD to 4.1.7
- general code cleanup of the service file. Back then when I created it I wasn't sure about nixpkgs's coding style, now it should match it much better.
- reordered all options alphanumerically, before it was ordered according to `nsd-conf(5)` which didn't work out well
- add missing service options that have been added with previous NSD versions
- use `literalExample`
- validate config files during build time (more below)
- change how NSD's runtime environment is built (more below)
- add a non-backward compatible release note entry (made by @nbp)

Till now `$` signes in zone files needed escaping via `\`. That was due a weakness in the build process. With the last commit in this PR this is fixed. This change is the only one that breaks existing configurations. To inform users about this all configuration files are validated during build time. This means if a config file contains an error the whole NixOS build will fail. Further it emits a hint about the `$` sign change if it detects any escaped `$` in a zone file. This means that it will never generate a broken config and no one should end up with a broken system caused by this change (or any other in the users NSD config).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12487
base-commit: 88df0358180892c1b36822264394ec4bd66b17a4
