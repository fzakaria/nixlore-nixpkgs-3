From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pcsclite: refactor
Date: Fri, 10 Feb 2017 01:16:13 +0000
Message-ID: <21991.c278829379@nixpkgs.nixlore.dev>
In-Reply-To: <21991@nixpkgs.nixlore.dev>
References: <21991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21991#issuecomment-278829379
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On the udev - it looks like I'm just using the entries that come with libu2fhost.  I'm not sure if they're helping or not and I don't *think* they affect GPG, but I'm not sure as they're for access to /dev/hidraw*

```
  services.udev = {
    path = [ pkgs.systemd ];
    packages = [ pkgs.libu2f-host ];
    extraRules = ''
      SUBSYSTEM=="power_supply", ATTR{status}=="Discharging", ATTR{capacity}=="[0-5]", RUN+="${pkgs.systemd}/bin/systemctl hybrid-sleep"

    '';
  };
```
