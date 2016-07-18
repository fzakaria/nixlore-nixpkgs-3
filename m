From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qtcreator unusable
Date: Mon, 18 Jul 2016 07:50:43 +0000
Message-ID: <17057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17057
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Qt Creator segfaults when an attempt to open the options menu is made and cannot create new projects. It also doesn't seem to be able to open existing projects, with errors similar to the new project issue for qmake projects. This presents a serious obstacle to developing Qt applications on NixOS--even if you're not using it as an IDE, it's by far the easiest way to lay out a GUI. This occurs regardless of the presence of a DE.
### Steps to reproduce
#### Segfault
1. `nix-env -iA nixos.qtcreator && qtcreator`
2. Open the "Tools" menu and select "Options"
#### Unable to create a new project
1. `nix-env -iA nixos.qtcreator && qtcreator`
2. Click "New Project," then "Choose," then "Next"
3. Observe "No valid kits found." error
## Technical details

nixos-version is `16.09pre85931.125ffff`
Issues reproduce on master. The segfault does not reproduce on 16.03, but issues creating a new project do.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17057
