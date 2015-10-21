From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] filesystems: use list of strings for fs options
Date: Wed, 21 Oct 2015 18:31:44 +0000
Message-ID: <10518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10518
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allow usage of list of strings instead of a comma-separated string for filesystem options. Deprecate the comma-separated string style with a warning message; convert this to a hard error after 16.09.
15.09 was just released, so this provides a deprecation period during the 16.03 release.

I've tested that this will provide a deprecation warning for current setups, that switching to a list of strings makes the warning go away, and that the warning becomes a hard error if the version if 16.09.

A few notes for review:
- I have little Perl experience so I'd appreciate extra review on my changes to nixos-generate-config.pl.
- config.system apparently wasn't available in filesystem.nix so instead of using config.system.nixosRelease I read the .version file directly - let me know if there's a better way to do this.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10518
base-commit: 61d7fde27c03b31abca9960fac8a2fd17cc398c3
