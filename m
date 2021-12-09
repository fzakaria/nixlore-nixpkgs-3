From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] NixOS/auto-upgrade: offer the possibility to define a reboot window during which the system may be automatically rebooted
Date: Thu, 09 Dec 2021 20:28:10 +0000
Message-ID: <77622.c990221843@nixpkgs.nixlore.dev>
In-Reply-To: <77622@nixpkgs.nixlore.dev>
References: <77622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77622#issuecomment-990221843
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Taking another look at this, unless I'm missing something, I think there's a big flaw with this: It's not useful, because the upgrade time is already fixed by the `system.autoUpgrade.dates` options. Assuming `system.autoUpgrade.allowReboot` is enabled:
- If `system.autoUpgrade.dates` is within `system.autoUpgrade.rebootWindow`, then it always reboots at 4:40 if there was a kernel/initrd update.
- Otherwise it never does, even if there are kernel/initrd updates, because it always happens at the same time.

As such, the `rebootWindow` option doesn't really do anything. Yes there's `system.autoUpgrade.randomizedDelaySec`, but that doesn't make it much better.
