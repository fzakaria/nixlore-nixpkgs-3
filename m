From: "eisbaer-north" <eisbaer-north@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: can't forward port to vm
Date: Thu, 03 May 2018 07:37:52 +0000
Message-ID: <39908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39908
X-GitHub-Login: eisbaer-north
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I have a nixos host running a kvm vm. i want to forward the external port 22221 to the ssh port of the virtual machine so i can ssh into my vm from the outside (`ssh ip -p 22221`)

This is my nat configuration

```
networking.nat = {
  enable = true;
  externalInterface = "enp0s20";
  forwardPorts = [
    {
      sourcePort = 22001;
      proto = "tcp";
      destination = "192.168.122.122:22";
    }
  ];
};
```


## Technical details
- system: `"x86_64-linux"`
 - host os: `Linux 4.9.86, NixOS, 17.09.3243.bca2ee28db4 (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/39908
