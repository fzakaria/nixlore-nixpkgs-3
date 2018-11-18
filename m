From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [18.09] live555: 2018.02.28 -> 2018.10.17
Date: Sun, 18 Nov 2018 17:20:10 +0000
Message-ID: <50613.c439709494@nixpkgs.nixlore.dev>
In-Reply-To: <50613@nixpkgs.nixlore.dev>
References: <50613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50613#issuecomment-439709494
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50613&attempt_id=f5d43cbe-5e0c-4f63-b64c-5d8b3e571d86)

The following builds were skipped because they don't evaluate on aarch64-linux: live555

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
