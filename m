From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Request for fail-safe rollback feature
Date: Mon, 03 Apr 2023 12:26:37 +0000
Message-ID: <65477.c1494231918@nixpkgs.nixlore.dev>
In-Reply-To: <65477@nixpkgs.nixlore.dev>
References: <65477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65477#issuecomment-1494231918
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To me it looks like the easiest solution would be to solve this in `nixos-rebuild`:
- Read target of `/run/current-system` at the beginning
- Check that the action is not `switch` or `boot`
- After running stc, check if anything went wrong and use the store path from the first list item to go back

For remomte switches (not sure how well they are supported in `nixos-rebuild`) a nice bonus feature would be something like:
> systemd-run --description='switchback' --on-active=5m --service-type=oneshot ${oldSystem}/bin/switch-to-configuration ${action}

This would allow automatic rollback when something goes wrong AND the machine is not reachable anymore (would also work with reboot rather than rolling back live)
