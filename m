From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mono-addins: 1.2 -> 1.3.3
Date: Thu, 20 Sep 2018 15:45:21 +0000
Message-ID: <46999.c423233070@nixpkgs.nixlore.dev>
In-Reply-To: <46999@nixpkgs.nixlore.dev>
References: <46999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46999#issuecomment-423233070
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46999&attempt_id=0893ed3f-10b9-4427-ae40-2796aa3c32d0)

The following builds were skipped because they don't evaluate on aarch64-linux: mono-addins

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
