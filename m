From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/generate-config: Btrfs mounts aren't bind mounts
Date: Fri, 29 Aug 2014 21:54:25 +0000
Message-ID: <3867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3867
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, we detect any mount points which use the same device but
exist inside of other mount points as bind mounts. This works for
filesystems which are only ever mounted from a device a single time.
However, btrfs contains subvolumes, which are separate filesystem
entities within the same device. These subvolumes are potentially
mounted inside of other mounts for the same btrfs device. Therefore, the
generate config script detects these as bind mounts and breaks the
mountpoint.

Since btrfs is designed to handle many mountpoints for the same device,
it also internally allows you to mount the same device many times. It
even allows you to mount a subvolume or root volume multiple times
within the same filesystem tree. Therefore, it is okay to treat a bind
mount as a regular btrfs mount as it will achieve the same effect.

This patch changes the behavior to simply generate normal entries for
all btrfs mounts, regardless of whether they are bind mounts or not.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3867
base-commit: d43f1c86bdd6cc90d93f99005f18b725315ec1c8
