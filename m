From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] systemd: 243.7 -> 245
Date: Fri, 17 Apr 2020 21:34:18 +0000
Message-ID: <85334.r395775296@nixpkgs.nixlore.dev>
In-Reply-To: <85334@nixpkgs.nixlore.dev>
References: <85334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85334#pullrequestreview-395775296
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First of all thanks a lot for the hard work! I just updated my local systemd to v245 by setting `systemd.package` to `pkgs.systemd` from this PR's base branch.

I didn't have any issues when switching to the new configuration, systemd re-execed itself without any problems. Also (re)booting into a NixOS configuration with `systemd` v245 worked perfectly fine.

I'll keep using this systemd version for at least a few days now to ensure that I don't stumble upon any issues.

--- 
However I guess I found some kind of regression:

in my sway config I run `systemctl --user import-environment` and `systemctl --user start graphical-session.target` after that.

However, the `nextcloud-client.service` from [`home-manager`](https://github.com/rycee/home-manager/blob/master/modules/services/nextcloud-client.nix) (which is triggered by the `graphical-session.target` that is started from the sway-config) breaks since it's missing needed env-vars like `$WAYLAND_DISPLAY`.

As an ugly, temporary workaround, I'm now running `exec systemctl --user import-environment && sleep 2` before starting the `graphical-session.target` which appears to fix the issue. Unfortunately this isn't an issue that just happened to occur once, I rebooted several times and the issue was completely reproducible.

Is this explanation sufficient for you or do you need e.g. a VM declaration to reproduce this? :)
