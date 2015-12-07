From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOps - VirtualBox - "kernel driver not accessible"
Date: Mon, 07 Dec 2015 06:36:20 +0000
Message-ID: <11517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11517
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I start VirtualBox without Nixops, I can create and use virtual machines without any problems.
But when I try to deploy a vm with nixops (as a not-root-user), I get the error "kernel driver not accessible".

My configuration.nix looks like this:
```
...
virtualisation = {
    virtualbox = {
      host.enable = true;
    };
    libvirtd.enable = true;
  };
...
  users.extraUsers.markus = {
    isNormalUser = true;
    uid = 1000;
    description = "Markus Wotringer";
    extraGroups = [
      "users"
      "wheel"
      "disk"
      "networkManager"
      "audio"
      "video"
      "libvirtd"
      "kvm"
      "vboxusers"
    ];
  };
  users.extraGroups.vboxusers.members = ["markus"];
```
My machine.nix looks like this:
```
{
  network.description = "Jenkins Server";
  jenkins = {config, pkgs, ...}:
  {
    services.jenkins = {
      enable = true;
    }; 
    networking.firewall.allowedTCPPorts = [ config.services.jenkins.port ];
    deployment = {
      targetEnv = "virtualbox";
      virtualbox.memorySize = 1024;
    };
  };
}
```
I do the following shell commands:
```
nixops create machine.nix -d machine
nixops deploy -d machine # <- ERROR
```
The same commands as root yield no errors.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11517
