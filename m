From: "charles-cooper" <charles-cooper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-rebuild switch --upgrade fails with infinite recursion encountered
Date: Tue, 05 May 2015 16:40:56 +0000
Message-ID: <7707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7707
X-GitHub-Login: charles-cooper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am having trouble upgrading to unstable from 14.12

```
$ nixos-version
14.12.648.c7f7f12 (Caterpillar)
$ nix-env --version
nix-env (Nix) 1.8
```

My configuration file is vanilla except for this being an ec2 instance:

```
$ cat /etc/nixos/configuration.nix 
{ config, pkgs, ...}:
{
  imports = [ ./amazon-base-config.nix ];
  ec2.hvm = true;

  environment.systemPackages = with pkgs; [
    wget
    vim
    bashCompletion
  ];

  services.openssh.enable = true;

  security.sudo.wheelNeedsPassword = false;
  users.extraUsers.charles = {
    isNormalUser = true;
    home = "/home/charles";
    extraGroups = ["wheel" "networkmanager"];
    description = "Charles Cooper";
    openssh.authorizedKeys.keys = [
      "ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAABAQC7wZD6M33wVs9t7XBPZcWvHtRs5QsySdoIp+DGt/mdJLd/F9QSUJf4lKiOE0zkee0cd2kDV/8qiPxmIR4Mhicp4vQAs8kpsLUO60WzgS7fHVYCxbrYas8Pchwm2+k2uzAhbK4GwxeMyc4NX3uk3TqtIZepjXJANycxpVNj+j2nYcT/Tx/R85JiqvV6zI2Iq7koCsSMK2H0qyDTNPuPYA2MgTQGXQoJbBb9BQft6+VfnZ25ppEqgzunIozvyEj74+5sIU1WT19CxIUOE6XJTwVTyzhxa30aw9HC2yvd+UPIP/k349+eMNX2fricNza5RGjpWqBe/u9H+MbFjTDRuVsr charles@macaque"
      "ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAABAQC6Km83uEx3MnUjbCvy+QYfCMuIqlXVUXwJ9ln0HjYkZdkyJ2xe+czcmQWhWfZF0zATcacVpvu9HFb7i2LlTYFcJ6Od6KmG6AbJGoYQvxzLg9B/PLuIe2UMx4+L86pWH+KvOMyH2eiZy/tei33S8NFLV9XSFHLxkCnFNB7Kb0liDr2+qtcZbo6EEuWYQ21wh4Naqk8agROaQ29LfMnMBfABt9Y+BtAIW3FWJSGybpS0glv0It7l6yETUA20npUeRu06NF591YngaUy9i2DRy1gULXIgzZnrLVXBrTygJXW0KKC9rGMLidu5ftMXoI1qh4eXusRJz9F5uKzDirIamw9x charles@lenovo-ideapad"
    ];
  };
}
```

Upgrading on the 14.12 channel is fine, but upgrading to unstable fails:

```
$ sudo nixos-rebuild switch --upgrade --show-trace
downloading Nix expressions from ‘https://nixos.org/releases/nixos/unstable/nixos-15.05pre61665.4c01e6d/nixexprs.tar.xz’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 5592k  100 5592k    0     0  2478k      0  0:00:02  0:00:02 --:--:-- 2479k
unpacking channels...
building Nix...
error: while evaluating the attribute ‘config’ at "/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/nixos/lib/eval-config.nix":50:5:
while evaluating the attribute ‘config’ at "/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/modules.nix":82:25:
while evaluating ‘yieldConfig’ at "/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/modules.nix":69:29, called from "/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/modules.nix":68:16:
while evaluating ‘mergeModules’ at "/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/modules.nix":160:26, called from "/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/modules.nix":59:17:
while evaluating ‘mergeModules'’ at "/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/modules.nix":164:36, called from "/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/modules.nix":161:5:
while evaluating ‘concatMap’ at "/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/lists.nix":54:18, called from "/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/modules.nix":200:9:
while evaluating ‘fold’ at "/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/lists.nix":20:19, called from "/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/modules.nix":59:38:
while evaluating ‘fold'’ at "/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/lists.nix":23:15, called from "/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/lists.nix":27:8:
while evaluating ‘closeModules’ at "/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/modules.nix":86:27, called from "/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/modules.nix":54:16:
while evaluating anonymous function at "/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/modules.nix":88:49, called from "/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/lists.nix":49:19:
infinite recursion encountered
error: while evaluating the attribute ‘pkgs’ at "/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/nixos/lib/eval-config.nix":63:32:
while evaluating the attribute ‘config’ at "/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/modules.nix":82:25:
while evaluating ‘yieldConfig’ at "/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/modules.nix":69:29, called from "/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/modules.nix":68:16:
while evaluating ‘mergeModules’ at "/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/modules.nix":160:26, called from "/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/modules.nix":59:17:
while evaluating ‘mergeModules'’ at "/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/modules.nix":164:36, called from "/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/modules.nix":161:5:
while evaluating ‘concatMap’ at "/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/lists.nix":54:18, called from "/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/modules.nix":200:9:
while evaluating ‘fold’ at "/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/lists.nix":20:19, called from "/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/modules.nix":59:38:
while evaluating ‘fold'’ at "/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/lists.nix":23:15, called from "/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/lists.nix":27:8:
while evaluating ‘closeModules’ at "/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/modules.nix":86:27, called from "/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/modules.nix":54:16:
while evaluating anonymous function at "/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/modules.nix":88:49, called from "/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/lists.nix":49:19:
infinite recursion encountered
building the system configuration...
error: while evaluating the attribute ‘config.system.build.toplevel’ at "/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/nixos/lib/eval-config.nix":50:5:
while evaluating the attribute ‘config’ at "/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/modules.nix":82:25:
while evaluating ‘yieldConfig’ at "/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/modules.nix":69:29, called from "/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/modules.nix":68:16:
while evaluating ‘mergeModules’ at "/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/modules.nix":160:26, called from "/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/modules.nix":59:17:
while evaluating ‘mergeModules'’ at "/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/modules.nix":164:36, called from "/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/modules.nix":161:5:
while evaluating ‘concatMap’ at "/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/lists.nix":54:18, called from "/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/modules.nix":200:9:
while evaluating ‘fold’ at "/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/lists.nix":20:19, called from "/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/modules.nix":59:38:
while evaluating ‘fold'’ at "/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/lists.nix":23:15, called from "/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/lists.nix":27:8:
while evaluating ‘closeModules’ at "/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/modules.nix":86:27, called from "/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/modules.nix":54:16:
while evaluating anonymous function at "/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/modules.nix":88:49, called from "/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/lists.nix":49:19:
infinite recursion encountered
```

Anybody know what's going on?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7707
