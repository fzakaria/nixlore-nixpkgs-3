From: "rushmorem" <rushmorem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: hwdb.bin does not exist, please run udevadm hwdb --update
Date: Mon, 08 Dec 2014 11:27:03 +0000
Message-ID: <5260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5260
X-GitHub-Login: rushmorem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm running NixOS on the unstable channel. Hadn't updated my system in a couple of weeks or so. Yesterday I ran `nixos-rebuild switch --upgrade`. Upon restarting the machine GUI applications can't run, since X11 is failing to start.

The system partition is encrypted. Right before I get prompted for the passphrase I'm getting an error message saying `hwdb.bin does not exist, please run udevadm hwdb --update`. Once I enter my passphrase, the system proceeds to boot fine. I can login into xterm and all command line applications are running fine. Can't run any GUI apps though.

I tried running the said command by putting it in my configuration.nix file as `boot.postBootCommands` ie `boot.postBootCommands = "udevadm hwdb --update";` to no avail.

In `/var/log/x-0.log` and `/var/log/X.0.log` I'm seeing the following error message... `(EE) systemd-logind: failed to get session: PID 2804 does not belong to any known session`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/5260
