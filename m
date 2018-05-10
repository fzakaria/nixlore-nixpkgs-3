From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: librsvg refers to the build directory
Date: Thu, 10 May 2018 19:49:56 +0000
Message-ID: <40299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40299
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/40197 introduced `installedTests` output to librsvg. You can try running them using `env XDG_DATA_DIRS=$(nix-build -A librsvg.installedTests)/share nix-shell -p gnome-desktop-testing --run 'gnome-desktop-testing-runner'` Unfortunately, they fail because librsvg points to font files in the `/build` directory. I opened an [upstream bug](https://gitlab.gnome.org/GNOME/librsvg/issues/259).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/40299
