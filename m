From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bazel: builds twice, because cache is not shared
Date: Tue, 17 Jul 2018 09:17:12 +0000
Message-ID: <43654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43654
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently (bazel `0.15.1`), it bootstraps (about 10–20 minutes on laptop hardware) and then the nix expression proceeds to build the bash completions, which start another complete build of the bazel project (same amount of targets, protobuf is rebuilt). This has lead to timeouts with ofborg.

The build cache should be shared between the two builds, and the bash completions might also be done in a different derivation. This might be doable by specifying `--disk-cache` with a cache directory for both builds.

Not very high priority for now. cc maintainer @mboes

---
GitHub: https://github.com/NixOS/nixpkgs/issues/43654
