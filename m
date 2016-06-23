From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: referencing /dev/disk/by-partuuid/... in postBootCommands hangs after systemd updated from 220 to 225
Date: Thu, 23 Jun 2016 15:51:27 +0000
Message-ID: <16460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16460
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After updating my desktop from 15.09 to 16.03, it hangs on boot after
printing the message `regenerating udev hardware database...`. I do not
think the problem is directly related to that message; see below. Any
ideas for debugging this?

Here's what I've figured out so far:
- Using git-bisect, it seems that the problem starts at commit
  ecbe04b4, "systemd: Update to 225". (I had to cherry-pick 3cc04956,
  "libseccomp: Fix hash", to got it to build.)
- I don't think the script that prints "regenerating udev hardware
  database" is the one that hangs. I added a debugging echo command to
  the end of system.activationScripts.udevd (in
  nixos/modules/services/hardware/udev.nix), and I saw the extra message
  when I booted. So the hang happens after.
- The problem also happens on master (commit 0167eef9).
  The `regenerating udev hardware database...` message is no longer
  printed at master (I think that code was changed between 16.03 and master); the last messages before the hang are `setting up /etc...` and a bunch of "removing obsolete symlink ..." and "removing group ..." messages.

My next step was going to be to add more debugging statements to the
boot process, but I'm having trouble figuring out where any of that
stuff is. I can't find where `system.activationScripts.udevd` is called
from, and I was mystified to find that grep -R "egenerating udev"
/nix/store/(...)-nixos-16.0.3.git.3cc0495M produces no output (except
some errors, e.g. etc/zoneinfo/posix is a directory loop).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16460
