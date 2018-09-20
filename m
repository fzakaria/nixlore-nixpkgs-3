From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] installer: autorun xserver in graphical media
Date: Thu, 20 Sep 2018 16:34:30 +0000
Message-ID: <46997.c423249747@nixpkgs.nixlore.dev>
In-Reply-To: <46997@nixpkgs.nixlore.dev>
References: <46997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46997#issuecomment-423249747
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would like to know why it wasn't the default. There is probably a reason behind, and knowing it helps ensuring we don't cause any unintended issues.

* * *

Though, I think this requires the one important sub-feature: the installer media should present an option that disables the `display-manager.service` so one can use the graphical iso without having X started; in case starting X is causing issues. IIRC this can be done through a [`systemd.mask=display-manager.service`](https://www.freedesktop.org/software/systemd/man/kernel-command-line.html) option on the kernel command line.
