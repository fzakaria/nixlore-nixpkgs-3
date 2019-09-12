From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mkDerivation: Expose pname & version in meta
Date: Thu, 12 Sep 2019 22:21:23 +0000
Message-ID: <68620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68620
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nix only knows of `name` attribute and considers `pname` what parseDrvName spits out. Unfortunately, that fails to account for many real-life packages that have variants or dashes followed by number in their name. Since many of packages in nixpkgs already have pname corresponding to project name, we will export it here. We will fallback to the parseDrvName algorithm when pname is not present.
We handle the version similarly.

This will be useful for Repology as well as any other scripted processing of Nixpkgs JSON dump.

See: https://github.com/NixOS/nixos-homepage/issues/306

---
GitHub: https://github.com/NixOS/nixpkgs/pull/68620
base-commit: 2a3aa4d18bc828f8c9e6ff9659a035cda6c2d3da
