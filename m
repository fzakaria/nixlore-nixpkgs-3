From: "kReoSo" <kReoSo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: enabled samba, but no smbpasswd/pdbedit exists
Date: Sat, 04 Feb 2017 14:09:01 +0000
Message-ID: <22435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22435
X-GitHub-Login: kReoSo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

services.samba.enable = true;
smbd.service and nmbd.service work, 

```
zsh/3 523 % systemctl | grep -i samb                                                                                /etc/nixos
samba-nmbd.service                                                                                    loaded active running   Samba Service Daemon nmbd
samba-smbd.service                                                                                    loaded active running   Samba Service Daemon smbd
samba-winbindd.service                                                                                loaded active running   Samba Service Daemon winbindd
samba.target                                                                                          loaded active active    Samba Server
```


but when I invoke the command smbpasswd/pdbedit,

```
zsh/3 520 [1] % smbpasswd
The program ‘smbpasswd’ is currently not installed. It is provided by
several packages. You can install it by typing one of the following:
  nix-env -iA nixos.samba
  nix-env -iA nixos.samba3
  nix-env -iA nixos.samba3_light
```

Do I need to install samba explicitly, even if I enabled the service and the services run? 

## Technical details
17.03pre99759.f66d782 (Gorilla)
nix-env (Nix) 1.11.6

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22435
