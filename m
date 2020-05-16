From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sway: How to package the scripts in contrib/
Date: Sat, 16 May 2020 20:35:15 +0000
Message-ID: <87979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87979
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Background

Since the introduction of `grimshot` there is some demand to package the contributed scripts for Sway: https://github.com/swaywm/sway/tree/master/contrib

- `autoname-workspaces.py`: Adds icons to the workspace name for each open window
  - Not useful to package, code must be customized (`WINDOW_ICONS`)
- `grimshot`: A helper for screenshots within Sway
  - The most popular script (useful to package)
- `inactive-windows-transparency.py`: Makes inactive windows transparent
  - Could be useful to package since `transparency_val` can be changed from the CLI (`-o` option)

Additional scripts might(/will) be added in the future. All scripts should obviously only (or at least mainly) be useful for Sway.

### Question

How should we package these scripts in Nixpkgs. Do we include all relevant scripts in a single package (e.g. `sway-contrib` or `sway.contrib`) or do we add a package for each relevant script?
Feel free to state your position (ideally also why) and/or add arguments ;)

### Arguments

Note: This is WIP/incomplete.

- **New:** Use a package set, e.g. `sway-contrib` (with `sway-contrib.grimshot`, etc.)
  - Should combine the advantages of both of the following options
  - Currently seems like the best option
- A single package (draft: https://github.com/primeos/nixpkgs/commit/2b079e57ddd470db7ea28debb8066035eb5ab10c)
  - Doesn't get out of hand if a lot of new scripts appear
  - Easier to discover
  - It is clear that the scripts are only intended to be used with Sway
- One package per script (Grimshot: #87831)
  - Smaller closure (each script has only its own dependencies - a user doesn't have to install all dependencies for just one script)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/87979
