From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Find a solution to distribute `mongodb` despite its license restrictions
Date: Thu, 26 Mar 2020 17:23:29 +0000
Message-ID: <83433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83433
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In #40082, `mongodb` has been updated to its latest versions (3.4.24, 3.6.13, 4.0.12). Those are relicensed under MongoDB's [`sspl`](https://www.mongodb.com/licensing/server-side-public-license/faq)-license.

This license is not OSI-approved, but still allows redistribution and modification. However there are some restrictions e.g. for SaaS providers (see section 13 of the license). Because of that, it's currently marked as unfree in our `license`-attrset.

However, this has the downside that everyone has to compile their own `mongodb` which takes some time and resources since Hydra doesn't build unfree software. In [`#nixos-dev`](https://logs.nix.samueldr.com/nixos-dev/2020-03-26#3227422;) it has been suggested to update the licensing system to add a third category (e.g. `redistributable`) for packages that are actually unfree, but can be redistributed by Hydra (see also #47237 for that).

cc @worldofpeace @Drakonis @aanderse

---
GitHub: https://github.com/NixOS/nixpkgs/issues/83433
