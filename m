From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: The switch-to-configuration.pl logic is hard to follow and not really documented
Date: Tue, 28 Mar 2017 16:26:57 +0000
Message-ID: <24409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24409
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying to figure out which variable I need to set if I don't want switch-to-configuration to stop my service. Poking around [switch-to-configuration.pl](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/activation/switch-to-configuration.pl), I find several variables that seem relevant, buried in a sea of nested conditionals in perl that make it rather hard to figure out when it makes sense to use each variable.

Here's a few of those variables:

* `X-StopOnRemoval`
* `X-StopOnReconfiguration`
* `X-ReloadIfChanged`
* `X-RestartIfChanged`
* `X-StopIfChanged`
* `RefuseManualStop`
* `RefuseManualStart`

It also seems like the suggested possible "space of variation" of these variables is larger than you'll actually benefit from. For example, eyeballing the logic, it seems like setting `X-ReloadIfChanged` means that `X-RestartIfChanged`, `RefuseManualStop`, and `X-StopIfChanged` will be ignored.

Not fully understanding the logic enough to have a strong opinion on this, it seems at first glance like some of those variables would be easier to follow if they turned into e.g., `X-ActionIfChanged` (which could take on values like `Reload`, `Restart`, or `Stop`). Either way I'm still having trouble distinguishing semantic differences between "changed" and "reconfiguration".

cc @edolstra

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24409
