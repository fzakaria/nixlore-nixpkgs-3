From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NetworkManager.service not found
Date: Sun, 02 Dec 2018 11:58:43 +0000
Message-ID: <51375.c443502099@nixpkgs.nixlore.dev>
In-Reply-To: <51375@nixpkgs.nixlore.dev>
References: <51375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51375#issuecomment-443502099
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because we are renaming `NetworkManager.service` to `network-manager.service` this
breaks other units: 

```
systemctl cat NetworkManager-wait-online.service
# /nix/store/l3kjl4rsbj184g9vj2703xp2milwh28k-network-manager-1.12.2/etc/systemd/system/NetworkManager-wait-online.service
[Unit]
Description=Network Manager Wait Online
Documentation=man:nm-online(1)
Requires=NetworkManager.service
After=NetworkManager.service
Before=network-online.target

[Service]
Type=oneshot
ExecStart=/nix/store/l3kjl4rsbj184g9vj2703xp2milwh28k-network-manager-1.12.2/bin/nm-online -s -q --timeout=30
RemainAfterExit=yes

[Install]
WantedBy=network-online.target
```

cc @flokli
