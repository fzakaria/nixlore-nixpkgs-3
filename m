From: "pstn" <pstn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Taskserver not updating it's config
Date: Sun, 12 Feb 2017 16:29:31 +0000
Message-ID: <22705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22705
X-GitHub-Login: pstn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right now a running taskserver isn't affected by a nixos config change because the actual config file, taskserver uses only gets initialized with an include of the internal configuration file.
Also this leads to breakage when nix-store garbage collects this file because there might be serveral newer versions that get ignored.
My proposal is to always symlink the newest config file to the data folder to fix this issue.

//cc @matthiasbeyer and @aszlig

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22705
