From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mono-addins: 1.2 -> 1.3.3
Date: Thu, 20 Sep 2018 15:44:56 +0000
Message-ID: <46999.c423232906@nixpkgs.nixlore.dev>
In-Reply-To: <46999@nixpkgs.nixlore.dev>
References: <46999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46999#issuecomment-423232906
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46999&attempt_id=5bc41f06-6d02-4d94-a299-d4e54d9992cb)

The following builds were skipped because they don't evaluate on x86_64-darwin: mono-addins

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
