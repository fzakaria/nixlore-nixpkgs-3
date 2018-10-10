From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS: warn if new release is out
Date: Wed, 10 Oct 2018 07:28:44 +0000
Message-ID: <20182.c428467120@nixpkgs.nixlore.dev>
In-Reply-To: <20182@nixpkgs.nixlore.dev>
References: <20182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20182#issuecomment-428467120
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, don't close. How I envision this to be implemented:

1. Add a script `is-nixos-up-to-date`. It should be able to detect a) which channels are checked out; b) which channel is NixOS built from; c) how old (in time and commits) are current channels behind; d) which NixOS release are maintained and how long
2. when `system.nixos.notifications.enable = true;`, run that script on some interval. Maybe schedule extra run after each `system.autoUpgrade`. Saved output in JSON somewhere in `/var/nixos`
3. When `system.nixos.notifications.loginShell.*` are set, add appropriate notifications to login shell init script. When `system.nixos.notifications.X11.*` - it will add notifications via libnotify, if X is available.
4. Possible options for notifications are: `new-release`, `is-supported`, `is-old` (to show something for unstable channels), `weekly-news`, `reboot-required` (or `outdated-services`, for services which were not restarted during system activation. For example, it is newbie error to assume that update of kernel on Linux is done without reboot - on NixOS you still have to reboot; display manager is not restarted on `nixos-rebuild switch`)
5. For users of `nix-channel`: run that script in the end of `nix-channel --upgrade` and show only `new-release` and `is-supported` notices.

Also, not sure if this has to be per-user.
