From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Drop libnm-gtk
Date: Tue, 28 Aug 2018 13:45:16 +0000
Message-ID: <45707.c416589621@nixpkgs.nixlore.dev>
In-Reply-To: <45707@nixpkgs.nixlore.dev>
References: <45707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45707#issuecomment-416589621
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45707&attempt_id=4396f4d3-2455-4a7a-9366-0c611dab5a94)

The following builds were skipped because they don't evaluate on x86_64-darwin: networkmanager-fortisslvpn, networkmanager-iodine, networkmanager-l2tp, networkmanager-openvpn, networkmanager-vpnc, networkmanager_strongswan, networkmanagerapplet

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
