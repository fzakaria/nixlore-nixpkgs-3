From: "FeepingCreature" <FeepingCreature@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cura needs LC_NUMERIC=C
Date: Sun, 06 Jan 2019 22:47:55 +0000
Message-ID: <53524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53524
X-GitHub-Login: FeepingCreature
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When running on a locale such as de_DE that has different number formats, Cura will fail to load STL files that use fractional coordinates, since they will fail to parse. To work around this, LC_NUMERIC=C should be set in the Cura wrapper script.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/53524
