From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-networkd: Generated network configuration breaks resolved DBus API
Date: Tue, 15 Oct 2019 06:41:22 +0000
Message-ID: <18962.c542062969@nixpkgs.nixlore.dev>
In-Reply-To: <18962@nixpkgs.nixlore.dev>
References: <18962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18962#issuecomment-542062969
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think wildcards are supported, though not documented. This allows you to opt into DHCP for each interface type, including your USB modem.
```
networking.interfaces."ens*".useDHCP = true;
```
