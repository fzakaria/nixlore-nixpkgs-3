From: "ToxicFrog" <ToxicFrog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: borgbackup configuration creates borg-repo before filesystems are mounted
Date: Mon, 28 Jan 2019 01:06:34 +0000
Message-ID: <54747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54747
X-GitHub-Login: ToxicFrog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/0576b0236940a69118c3cb1ab6406792185c7c1a/nixos/modules/services/backup/borgbackup.nix#L102

If the repo dir is local, it adds an activation script that creates the repo. This is (a) useless, because the _backup_ script will call `borg init` if necessary before creating a backup, and `borg init` will create the repo directory, and (b) dangerous, because the activation scripts run before systemd starts, which means if the borg repo is located on a filesystem that doesn't become available until later in the boot process, it will create an empty directory under that mountpoint and prevent the filesystem from being mounted in the first place.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/54747
