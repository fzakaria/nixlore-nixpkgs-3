From: "ctheune" <ctheune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't change config to reflect new boot device
Date: Wed, 03 Feb 2016 09:06:29 +0000
Message-ID: <12789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12789
X-GitHub-Login: ctheune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The ordering of actions when activating a configuration makes it impossible to switch grub to a new root device at the same time while adding the rules for udev to configure the name for this device.

It would be helpful to support this scenario: when deciding to switch block virtualization technology (e.g. switch from virtio-block to virtio-scsci) the names change. We're already going to abstract this away, but this needs a one-time change where we add a new udev rule. We'd love this to be possible in idempotent configuration, but: udev rules are not (and can not) be applied with the new configuration before that configuration is updated. grub is currently updated first thing. So, we're chasing our own tail here.

Not sure what a good way out of this is (asides writing an outside wrapper to nixos-rebuild that fixes this up).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12789
