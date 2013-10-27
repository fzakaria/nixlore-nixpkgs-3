From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Add ZFS dependencies to the initrd so that the zpool command works.
Date: Sun, 27 Oct 2013 09:41:40 +0000
Message-ID: <1128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1128
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

During my testing of zfs on root I was unable to mount the zfs pool because of missing shared libraries in the initrd. Looking back on old pull requests it looks as though someone thought they weren't necessary.

Additionally, I'm running a more recent kernel which does not wait for scsi devices to mount with the scsi_wait modules. Therefore, I added a hack to force the zpool import command to wait a reasonable amount of time until device nodes have come up.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1128
base-commit: 9726dded2745e98387b5472119fd67202bf4c8c6
