From: "fx-chun" <fx-chun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ModemManager.service fails to start on nixos-unstable
Date: Wed, 28 Nov 2018 20:53:04 +0000
Message-ID: <51187.c442600545@nixpkgs.nixlore.dev>
In-Reply-To: <51187@nixpkgs.nixlore.dev>
References: <51187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51187#issuecomment-442600545
X-GitHub-Login: fx-chun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Looks like the unit file the package is generating is invalid:~~ EDIT: service file is valid, nevermind!

ModemManager.service (nixos-unstable):
```
[Unit]
Description=Modem Manager

[Service]
Type=dbus
BusName=org.freedesktop.ModemManager1
ExecStart=/nix/store/cgzvb0mv6p73d10yq0q903xw1q68xiaw-modem-manager-1.7.990/sbin/ModemManager
StandardError=null
Restart=on-abort
CapabilityBoundingSet=CAP_SYS_ADMIN
ProtectSystem=true
ProtectHome=true
PrivateTmp=true
RestrictAddressFamilies=AF_NETLINK AF_UNIX
NoNewPrivileges=true

[Install]
WantedBy=multi-user.target
Alias=dbus-org.freedesktop.ModemManager1.service
```

ModemManager.service (nixos-stable):
```
[Unit]
Description=Modem Manager
After=syslog.target

[Service]
Type=dbus
BusName=org.freedesktop.ModemManager1
ExecStart=/nix/store/chnd3lmvqgkm89kqzc5n1x5xjr9kgrbk-ModemManager-1.6.8/sbin/ModemManager
StandardError=null
Restart=on-abort

[Install]
WantedBy=multi-user.target
Alias=dbus-org.freedesktop.ModemManager1.service
```

Will look into.
