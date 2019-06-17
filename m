From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix: add support for specifying additional nix paths
Date: Mon, 17 Jun 2019 09:15:28 +0000
Message-ID: <63201.c502602779@nixpkgs.nixlore.dev>
In-Reply-To: <63201@nixpkgs.nixlore.dev>
References: <63201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63201#issuecomment-502602779
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`mkAfter` does not seem to do anything. This, however, does:

```nix
{lib, ...}: {
  nix = {
    nixPath = lib.mkOptionDefault [
      "nixpkgs=/home/jtojnar/Projects/nixpkgs"
    ];
  };
}
```

```ShellSession
$ nixos-option -I nixos-config=/etc/nixos/configuration.nix nix.nixPath
Value:
[ "nixpkgs=/nix/var/nix/profiles/per-user/root/channels/nixos" "nixos-config=/etc/nixos/configuration.nix" "/nix/var/nix/profiles/per-user/root/channels" "nixpkgs=/home/jtojnar/Projects/nixpkgs" ]

Default:
[ "nixpkgs=/nix/var/nix/profiles/per-user/root/channels/nixos" "nixos-config=/etc/nixos/configuration.nix" "/nix/var/nix/profiles/per-user/root/channels" ]
```
