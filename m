From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Networkd cannot match interface types
Date: Thu, 29 Aug 2019 11:17:54 +0000
Message-ID: <49534.c526141380@nixpkgs.nixlore.dev>
In-Reply-To: <49534@nixpkgs.nixlore.dev>
References: <49534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49534#issuecomment-526141380
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that
```
nixos/modules/tasks/network-interfaces-systemd.nix
```
would only be created with `useNetworkd = true;` 

and apparently the `99-main.network` that it generates wildcard matches all interfaces to not break semantics of `networking.useDHCP` which will break container stuff  (Also see https://github.com/NixOS/nixpkgs/issues/18962)

So managing container network with networkd will work when `networking.useNetworkd = false;` but will probably break when `networking.useNetwork = true;`  to make stuff more complicated :)
