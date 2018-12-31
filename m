From: "bug-buster-yom" <bug-buster-yom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Gnome Tracker: no miners
Date: Mon, 31 Dec 2018 08:52:32 +0000
Message-ID: <53110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53110
X-GitHub-Login: bug-buster-yom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Installed NixOS 18.09 on several laptops, with Gnome. All Tracker dependant functions won't work (e.g. nothing to show in both Gnome Documents and Gnome Music).

Tracker is installed, but there are no miners available:

`tracker daemon --list-miners-available`

`0 collecteur est installé`

System installed in French, the message means that 0 miners are installed. Still, there IS a message from Tracker, which means that Tracker itself is installed.

### Steps to reproduce

Install NixOS 18.09 with:

- `services.xserver.displayManager.gnome3.enable = true;`
- `services.gnome3.tracker.enable = true;`
- `services.gnome3.tracker-miners.enable = true;`

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

- `system: "x86_64-linux"`
- `host os: Linux 4.14.88, NixOS, 18.09.1676.7e88992a8c7 (Jellyfish)`
- `multi-user?: yes`
- `sandbox: yes`
- `version: nix-env (Nix) 2.1.3`
- `nixpkgs: /nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/53110
