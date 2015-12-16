From: "aaronlevin" <aaronlevin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Set `link_power_policy_management` default to "max_performance"
Date: Wed, 16 Dec 2015 22:35:45 +0000
Message-ID: <11767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11767
X-GitHub-Login: aaronlevin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The kernel default for `link_power_management_policy` is `"max_performance"`. This commit: https://github.com/NixOS/nixpkgs/commit/f169f60575bec7c61626af180cae364d321b4bec set the NixOS default to `"min_power"`.

This issue (https://github.com/NixOS/nixpkgs/issues/11276) details my long journey to discover that, after several file system failures incorrectly attributed to `TRIM` and `NCQ` settings, the origin of my (and others') issues were around the `"min_power"` default setting. Setting it back to `"max_performance"` as per the kernel default resolved my issues.

I think we should use the kernel default of `"max_performance"` to assure the best experience for new users with SSDs and to conform to the defaults of the kernel and other distros.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11767
base-commit: b797a67ffb56d3072bba3d2f5646fb23223b0783
