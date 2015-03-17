From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos: ZFS auto-snapshot improvements
Date: Tue, 17 Mar 2015 04:19:20 +0000
Message-ID: <6846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6846
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The first commit does the following:
- Keeps zero-sized snapshots by default.
  Otherwise, in certain cases, snapshots of infrequently-modified filesystems
  can be kept for a much longer time than the user would normally expect,
  and cause a large amount of extra disk space to be consumed.
- Added flag to snapshot filesystems in parallel by default.
- Added a configuration option for zfs-auto-snapshot flags, so
  that the user can override them.
  For example, the user may want to append `--utc` to the list of default
  options, so that the snapshot names don't cause name conflicts or
  apparent time reversals due to daylight savings or timezone changes.
- Added the `zfs-auto-snapshot` command to the system packages.
  The user might want to manually run the command to see available
  command-line flags.

The second commit does the following:
- Refactor auto-snapshot systemd units to avoid repetition.
- Run snapshots during boot-up (i.e. make them persistent).
  If you power off your machine frequently, you could miss the execution
  of some snapshots.
  This is more troublesome the more infrequently the snapshots are
  triggered. For example, monthly snapshots only execute at exactly
  midnight on the first day of the month.  If you only have your
  machine powered on at that time with probability 50%, then half the
  snapshots won't be triggered.
  This means that if you wanted to keep 3 monthly snapshots, then instead
  of keeping 3 months' worth of snapshotted data as you expected, you would
  end up with snapshots spanning back 6 months.
  Adding the `Persistent = yes` option to auto-snapshot timer units makes
  a missed snapshot execute when booting up the machine.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6846
base-commit: 9395a4c645530d17e21b76f46384954d2417a668
