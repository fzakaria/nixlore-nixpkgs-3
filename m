From: "David-Moody" <David-Moody@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nextflow: add updateScript to support automated updates
Date: Tue, 15 Dec 2026 11:20:52 +0000
Message-ID: <602728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602728
X-GitHub-Login: David-Moody
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215112052.DFbYEYzrrI63bNf9XBy42BbNF4SkTQw1f4k_jjM9bTI@z>

I looked into why we got an automated PR for the latest update but not before that.

Looking at the logs for the bot, https://nixpkgs-update-logs.nixos.org/nextflow/, we usually have a Gradle dependency change which breaks the build.

This script should be automatically picked up by the bot and update the Gradle deps.json using the mitmCache.

I've tested this change by renaming deps.json, running `$(nix-build -A nextflow.updateScript)`, and diffing the new and old JSON to show no differences. nix-update ran but didn't do anything as there hasn't been a new Nextflow version.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

---
GitHub: https://github.com/NixOS/nixpkgs/pull/602728
base-commit: 3cd26cac6274f40a3d0cae9816fccb45c6a42470
