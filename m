From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wireguard: 0.0.20180925 -> 0.0.20181006
Date: Sat, 13 Oct 2018 12:42:48 +0000
Message-ID: <48315.c429538853@nixpkgs.nixlore.dev>
In-Reply-To: <48315@nixpkgs.nixlore.dev>
References: <48315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48315#issuecomment-429538853
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48315&attempt_id=2dc1a48c-5e4a-46bd-90ad-4515bd73fb92)

The following builds were skipped because they don't evaluate on x86_64-linux: wireguard-go

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
