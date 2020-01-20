From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/waybar: restart service
Date: Mon, 20 Jan 2020 14:48:52 +0000
Message-ID: <77392.c576307068@nixpkgs.nixlore.dev>
In-Reply-To: <77392@nixpkgs.nixlore.dev>
References: <77392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77392#issuecomment-576307068
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FlorianFranzen Thanks for the hint. I discovered that my waybar doesn't come up when I restart `on-abnormal` so I changed it back to `always`. At the moment it fails at first start with 

```
Jan 20 15:31:32 maschine systemd[1616]: Started Waybar as systemd service.
Jan 20 15:31:32 maschine waybar[1637]: cannot open display: 
Jan 20 15:31:32 maschine systemd[1616]: waybar.service: Main process exited, code=exited, status=1/FAILURE
Jan 20 15:31:32 maschine systemd[1616]: waybar.service: Failed with result 'exit-code'.
```

> Otherwise this change will also restart the bar multiple times on shutdown through clean signals as well as when returning clean or unclean exit codes, e.g. when the config is invalid.

That's not something I observed at least. Anyway I think its safer atm to restart it more often than less often.

Regarding `RestartSec`: I use the default value now.
