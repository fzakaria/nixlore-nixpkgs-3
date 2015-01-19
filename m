From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Enable /etc/rc.local compatibility via systemd
Date: Mon, 19 Jan 2015 11:20:41 +0000
Message-ID: <5848.c70478686@nixpkgs.nixlore.dev>
In-Reply-To: <5848@nixpkgs.nixlore.dev>
References: <5848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5848#issuecomment-70478686
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some comments:
- There is no need to actually instantiate `/etc/rc.local`, since you can just run the script directly from the Nix store:
```
serviceConfig.ExecStart = "${pkgs.writeScript ...}";
```
- The option should be named `boot.post<Something>Commands` indicating which stage of the boot it gets started (e.g. `postNetworkCommands`, since you've ordered it after `network.target`).
- Currently the systemd service will be restarted by `nixos-rebuild` if the unit file changes. So there should be a guard to ensure it gets run only once.
