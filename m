From: "yankedi" <yankedi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arachne: init at 0.4.0
Date: Thu, 24 Dec 2026 02:32:13 +0000
Message-ID: <606404.c8017700590@nixpkgs.nixlore.dev>
In-Reply-To: <606404@nixpkgs.nixlore.dev>
References: <606404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606404#issuecomment-8017700590
X-GitHub-Login: yankedi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated the PR to address packaging and review feedback:

- Fix duplicate native menu bar on Linux in Electron without interfering with `Alt` shortcuts.
- Generate `menu-icons.json` using `librsvg` (`rsvg-convert`) instead of writing an empty `{}`.
- Reuse upstream `build-tools` in `buildPhase` and move the staging/icon-generation script into `stage.mjs`.
- Link system `lcms2`, add `xdg-utils` to the bundled Node wrapper, and simplify OIDN / Electron 45 wrapper setup.
- Expand `checkPhase` (full `arachne_paint` lib tests, `arachne-cli` tests, offline JS unit tests) and `installCheckPhase` checks.
- Document packaging choices, pinned versions, and skipped tests inline per `pkgs/README.md`, and add `meta.sourceProvenance` / `meta.broken`.
- Verified `aarch64-linux` build in a QEMU VM in addition to `x86_64-linux`.
