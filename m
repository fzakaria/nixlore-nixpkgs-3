From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libarchive: Don't use github for patches
Date: Wed, 19 Mar 2014 06:04:17 +0000
Message-ID: <1983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1983
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Github dynamically generates patches in the git format-patch style each
time they are requested. This is problematic because the version string
at the bottom of the patch will change as github updates their version
of git, causing a sha256 hash mismatch.

This patch adds the CVE-2013-0211 patch to the git repo directly.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1983
base-commit: 584d6969439432fb8ff802ee81dc9b2e4a9e8e55
