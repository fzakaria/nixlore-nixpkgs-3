From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dmd,dtools,dub: 2.079.0 -> 2.079.1
Date: Thu, 24 May 2018 06:45:31 +0000
Message-ID: <41008.c391607043@nixpkgs.nixlore.dev>
In-Reply-To: <41008@nixpkgs.nixlore.dev>
References: <41008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41008#issuecomment-391607043
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41008&attempt_id=1fde7ebb-8563-4cc5-83ab-7dce89e30436)

The following builds were skipped because they don't evaluate on aarch64-linux: dmd, dub, dtools

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
