From: "wavewave" <wavewave@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] nixos-container: support user-defined extra binds
Date: Mon, 25 May 2015 19:35:12 +0000
Message-ID: <7993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7993
X-GitHub-Login: wavewave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

in this pull request, I implemented a new feature of declarative nixos-container, user-defined extra binding directories, in addition to `/nix/store`, `/nix/var`...  
This function enables data communication between host and containers, and the host effectively works as nfs server and containers works as nfs clients. It is quite useful for developing multiple server deployment on a single machine.

A directory in the host can be bound to a directory in the container as specified in the `extraBinds` attribute, whose value is a list of binding specifications. Each binding specification has `host`, `container` and `isReadOnly` attributes. `host` is the host directory, `container` is the directory mounted in the container and `isReadOnly` is a boolean attribute specifying whether the directory in the container will be read-only or not. 

The following is some example container setup in `/etc/nixos/configuration.nix`

```
containers.foo = 
    { privateNetwork = true;
      hostAddress = "192.168.100.10";
      localAddress = "192.168.100.11";
      autoStart = true;
      extraBinds = [ { host="/home/wavewave/www";
                       container="/webroot";
                       isReadOnly = true; }
                     { host="/home/wavewave/temp";
                       container="/home/wavewave/temp";
                       isReadOnly = false; }
                   ];
      config =
        {config, pkgs, ...}:
        { networking.firewall.enable = false;
          services.openssh.enable = true;     
          services.lighttpd = {
            enable = true;
            document-root = "/webroot";
          };      
        };
    };
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7993
base-commit: e8ebf051a9ecd812df563fd45bdf607e882da814
