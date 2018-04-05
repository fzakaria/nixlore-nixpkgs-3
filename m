From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yad: 0.37.0 -> 0.40.0
Date: Thu, 05 Apr 2018 14:06:34 +0000
Message-ID: <38467.c378948327@nixpkgs.nixlore.dev>
In-Reply-To: <38467@nixpkgs.nixlore.dev>
References: <38467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38467#issuecomment-378948327
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38467&attempt_id=4e4e480e-b356-4d14-864f-10f206cb4d02)

The following builds were skipped because they don't evaluate on x86_64-darwin: yad

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
