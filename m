From: "ameertaweel" <ameertaweel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.swh-storage: 4.3.0 -> 4.4.0
Date: Thu, 17 Dec 2026 05:34:35 +0000
Message-ID: <603491.r6385688487@nixpkgs.nixlore.dev>
In-Reply-To: <603491@nixpkgs.nixlore.dev>
References: <603491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603491#pullrequestreview-6385688487
X-GitHub-Login: ameertaweel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

Checked the following:

- Commit message follows the rules.
- The upstream changes are checked (changelog or compare link).
- License still matches the upstream license.
- The package builds on `x86_64-linux`.
  ```bash
  nix-build -A python3Packages.swh-storage https://github.com/r-ryantm/nixpkgs/archive/f65a4a9ba4a990202f4300c0a438a609fb582f72.tar.gz
  ````
- The library works:
  - Created a shell with `python3Packages.swh-storage`:
    ```nix
    pkgs.python3.withPackages(ps: [ ps.swh-storage ])
    ```
  - Test library:
    https://github.com/user-attachments/assets/13ed4f36-f6b1-44bd-87e7-345c5db9bc95

Reviewed-by: ameertaweel <ameertaweel@users.noreply.github.com>
