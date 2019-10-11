From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Switch to another configuration crashes X server
Date: Fri, 11 Oct 2019 15:24:21 +0000
Message-ID: <70954.c541109834@nixpkgs.nixlore.dev>
In-Reply-To: <70954@nixpkgs.nixlore.dev>
References: <70954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70954#issuecomment-541109834
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I'm able to trigger it with a minimal rebuild (ie. no changes).

from a66adfcc5bf6d12af8ca6d74621dae4dc95e8027 to a66adfcc5bf6d12af8ca6d74621dae4dc95e8027: 
```
  File: master->master
  building Nix...
  building the system configuration...
  trace: warning: The option `services.gnome3.gpaste.enable' defined in `/home/hed/src/nixconfiguration/co
  nfiguration.nix' has been renamed to `programs.gpaste.enable'.
  activating the configuration...
  setting up /etc...
  reloading user units for hed...
  setting up tmpfiles
```

going from the the proposed fix (https://github.com/hedning/nixpkgs/commit/e84811df74f8f5afc49ca08871838cfb9c5772b8) to a66adfcc5bf6d12af8ca6d74621dae4dc95e8027 doesn't kill the session. Going from a66adfcc5bf6d12af8ca6d74621dae4dc95e8027 to https://github.com/hedning/nixpkgs/commit/e84811df74f8f5afc49ca08871838cfb9c5772b8 also works  and results in this log:
```
  File: master->fix
  building Nix...
  building the system configuration...
  trace: warning: The option `services.gnome3.gpaste.enable' defined in `/home/hed/src/nixconfiguration/co
  nfiguration.nix' has been renamed to `programs.gpaste.enable'.
  stopping the following units: accounts-daemon.service
  NOT restarting the following changed units: display-manager.service, systemd-fsck@dev-sda2.service
  activating the configuration...
  setting up /etc...
  reloading user units for hed...
  setting up tmpfiles
  reloading the following units: dbus.service
  restarting the following units: polkit.service
  starting the following units: accounts-daemon.service
  the following new units were started: getty@tty1.service
```

Now just removing `getty@tt1.service` from gdm's service config seemed to work too, which does indicate that tty1 gets enabled or something.

Though it's pretty weird that @Ninlives can't reproduce :/
