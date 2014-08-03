From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Default RestartSec for xserver
Date: Sun, 03 Aug 2014 11:32:03 +0000
Message-ID: <3426.c50988185@nixpkgs.nixlore.dev>
In-Reply-To: <3426@nixpkgs.nixlore.dev>
References: <3426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3426#issuecomment-50988185
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With

```
systemd.services.display-manager.serviceConfig.RestartSec = "10s";
```

you get:

```
error: The unique option `systemd.services.display-manager.serviceConfig.RestartSec' is defined multiple times, in `/etc/nixos/configuration.nix' and `/home/lethal/nixpkgs/nixos/modules/services/x11/xserver.nix'.
```

Same goes for #3440, not being able to override NIX_PATH.
