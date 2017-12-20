From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xfce4-sensors-plugin: hddtemp permission denied
Date: Wed, 20 Dec 2017 12:57:07 +0000
Message-ID: <32887.c353056250@nixpkgs.nixlore.dev>
In-Reply-To: <32887@nixpkgs.nixlore.dev>
References: <32887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32887#issuecomment-353056250
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This can be solved by an additional line in `/etc/nixos/configuration.nix`:

```
security.wrappers.hddtemp.source = "${pkgs.hddtemp}/bin/hdtemp";
```

Nixpkgs alone can't setuid programs, so it can't be handled in user profile.

For system profile, `services.xserver.desktopManager.xfce` module might setuid `hddtemp` when `xfce.xfce4-sensors-plugin` is in `environment.systemPackages`.
