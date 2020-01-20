From: "FlorianFranzen" <FlorianFranzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/waybar: restart service
Date: Mon, 20 Jan 2020 00:31:02 +0000
Message-ID: <77392.c576065416@nixpkgs.nixlore.dev>
In-Reply-To: <77392@nixpkgs.nixlore.dev>
References: <77392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77392#issuecomment-576065416
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doom3wasagoodgame Waybar still has known bugs that can lead to crashes e.g. Alexays/Waybar#487,  Alexays/Waybar#481 and Alexays/Waybar#433.

I would remove the ```RestartSec = 5``` completely as there is no need to wait that long (the default is 100ms). By default the start rate limit stops any restarts that exceed 5 attempt per 10 seconds.

I think a ```Restart = "on-abnormal"``` would also be more in our interest, because that is really the case we want to fix here (see ```man systemd.service 5``` for details). Otherwise this change will also restart the bar multiple times on shutdown through clean signals as well as when returning clean or unclean exit codes, e.g. when the config is invalid.
