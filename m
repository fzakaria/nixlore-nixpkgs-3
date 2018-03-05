From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] maintainers: remove null fields
Date: Mon, 05 Mar 2018 16:16:34 +0000
Message-ID: <36347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36347
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

@peti noticed  nix-env was emitting errors to stderr about invalid meta field maintainers. Turns out the structured PR from @Profpatsch added some null fields to the maintainer list, causing this problem. I fixed the only two null fields present, and nix-env now shows no errors.

See: https://github.com/NixOS/nixpkgs/commit/f7da7fa0c3ab40b79a2358861831b925d2cb5a6b#commitcomment-27930583

---
GitHub: https://github.com/NixOS/nixpkgs/pull/36347
base-commit: ddf13e6646d7c9af1e9c86d42563756944c32b85
