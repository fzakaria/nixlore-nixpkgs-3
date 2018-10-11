From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Teleconsole
Date: Thu, 11 Oct 2018 18:14:04 +0000
Message-ID: <48108.c429063161@nixpkgs.nixlore.dev>
In-Reply-To: <48108@nixpkgs.nixlore.dev>
References: <48108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48108#issuecomment-429063161
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48108&attempt_id=b53d1ec9-b0c2-437d-a052-458d829dbcdc)

The following builds were skipped because they don't evaluate on aarch64-linux: teleconsole

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
