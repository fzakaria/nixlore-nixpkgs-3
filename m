From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] mkDerivation: cleaner handling of the `name` argument
Date: Fri, 01 Feb 2019 16:20:03 +0000
Message-ID: <55053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55053
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The logic in `mkDerivation` for checking whether the `name ` argument is given or not is wrong.

It gets a default value, and then to detect if `name` was present, its *value* is compared to the default one.

This in wrong in that: 1. it is too convoluted; and 2. it forces the evaluation of the value of the `name` attribute when we only care about it being here or not.

In this PR, we directly use standard constructs of the Nix language to detect whether attributes are present (`attrs ? name` and `attrs.name or …`).

Consequently, we can revert e20b65156cee92d30b43f8e339bd686bd83538cb, that was wrongly motivated.

Running `nix-review` yields: “Nothing changed”.

cc/ @matthewbauer.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/55053
base-commit: 9f6b441aecfc9a359244c7bb594017712a1e0532
