From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Setting buildMachines without distributedBuilds = true should throw an error
Date: Fri, 01 Mar 2019 20:29:00 +0000
Message-ID: <56593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56593
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

This surprised me when I set ```buildMachines``` to some local machines but no builders were being detected. This was very weird because /etc/nix/machines was generated correctly. Apparently, you also need to set ```distributedBuilds = true``` otherwise Nix won't pick up on /etc/nix/machines. Even if this is expected behavior, it should at least throw an error when you set ```buildMachines``` but not ```distributedBuilds = true```.

/cc @edolstra

### Steps to reproduce



## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/56593
