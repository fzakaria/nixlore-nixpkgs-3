From: "nimakalantar" <nimakalantar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] super-productivity-web: init at 20.4.0
Date: Thu, 24 Dec 2026 12:58:36 +0000
Message-ID: <606904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606904
X-GitHub-Login: nimakalantar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224125836.ON_MDTsQfL9JITuuR-ZMBC17jU-nLyIQ_-UZjzuXVdg@z>

Adds `super-productivity-web`, the production web frontend for [Super Productivity](https://github.com/super-productivity/super-productivity), matching the existing `super-productivity` desktop package at 20.4.0.

The frontend is built from the same upstream tag. Its `packages/plugin-dev` workspace has a separate lockfile and install, so its dependencies are fetched in a separate fixed-output derivation and copied into the source tree before running `npm run buildFrontend:prodWeb`. The output is static files under `share/super-productivity-web`.

## Things done

- [x] Built on `x86_64-linux`.

AI assistance: the derivation was drafted with `pi`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/606904
base-commit: fd174b72b83995b48278c012946dc9cf85ff2211
