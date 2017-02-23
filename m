From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: systemd-vconsole-setup.service seems to get started after every switch
Date: Thu, 23 Feb 2017 19:07:18 +0000
Message-ID: <23118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23118
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just built an EC2 image from a recent master and booted it up. It seems to tell me a "new unit" is started after every switch. I'd expect it to call it a new unit once and then not start it every time.

Version:
```
# nixos-version
17.03.git.15c05ad (Gorilla)
```
My configuration:
```nix
{ pkgs, lib, ... }:

{
  imports = [ <nixpkgs/nixos/modules/virtualisation/amazon-image.nix> ];
  ec2.hvm = true;

  services.httpd = {
    enable = true;
    adminAddr = "test@example.org";
    documentRoot = "${pkgs.valgrind.doc}/share/doc/valgrind/html";
  };
  networking.firewall.allowedTCPPorts = [ 80 ];
}
```
```
[root@host:~]# nixos-rebuild switch
building Nix...
building the system configuration...
updating GRUB 2 menu...
activating the configuration...
setting up /etc...
setting up tmpfiles
the following new units were started: httpd.service, keys.target, systemd-vconsole-setup.service

[root@host:~]# nixos-rebuild switch
building Nix...
building the system configuration...
updating GRUB 2 menu...
activating the configuration...
setting up /etc...
setting up tmpfiles
the following new units were started: systemd-vconsole-setup.service

[root@host:~]# nixos-rebuild switch
building Nix...
building the system configuration...
updating GRUB 2 menu...
activating the configuration...
setting up /etc...
setting up tmpfiles
the following new units were started: systemd-vconsole-setup.service
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/23118
