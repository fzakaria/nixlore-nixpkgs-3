From: "wavewave" <wavewave@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos-container: support user-defined extra binds
Date: Tue, 26 May 2015 12:11:20 +0000
Message-ID: <7993.c105502025@nixpkgs.nixlore.dev>
In-Reply-To: <7993@nixpkgs.nixlore.dev>
References: <7993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7993#issuecomment-105502025
X-GitHub-Login: wavewave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now in `/etc/nixos/configuration.nix`, one can specify `bindMounts` like the following.
Note that `hostPath` can be omitted if it is intended to be the same as the mounted path inside the container.

```
containers.foo = 
    { privateNetwork = true;
      hostAddress = "192.168.100.10";
      localAddress = "192.168.100.11";
      autoStart = true;
      bindMounts = { "/webroot" = { 
                       hostPath="/home/wavewave/www";
                       isReadOnly = true; 
                     };
                     "/home/wavewave/temp" = { 
                       isReadOnly = false; 
                    };
                  };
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
