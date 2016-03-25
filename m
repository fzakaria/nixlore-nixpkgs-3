From: "joelmo" <joelmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS user sockets: install section missing
Date: Fri, 25 Mar 2016 10:56:32 +0000
Message-ID: <14195.c201239277@nixpkgs.nixlore.dev>
In-Reply-To: <14195@nixpkgs.nixlore.dev>
References: <14195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14195#issuecomment-201239277
X-GitHub-Login: joelmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That would indicate the unit is linked to the wanted directories. Maybe it's not very helpful because one could read the nix config files or check by nix-repl. But system sockets get this Install section see nix-daemon:

```
joelmo ~/Documents/nixpkgs systemd-units $ systemctl cat nix-daemon.socket 
# /nix/store/cza0kkcp7qwwr4qgdlm4xkaschir0xl8-nix-1.11.2/lib/systemd/system/nix-daemon.socket
[Unit]
Description=Nix Daemon Socket
Before=multi-user.target
RequiresMountsFor=/nix/store
ConditionPathIsReadWrite=/nix/var/nix/daemon-socket

[Socket]
ListenStream=/nix/var/nix/daemon-socket/socket

[Install]
WantedBy=sockets.target
```
