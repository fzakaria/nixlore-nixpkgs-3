From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lyx: 2.2.3 -> 2.3.0
Date: Thu, 29 Mar 2018 21:28:16 +0000
Message-ID: <38073.c377377980@nixpkgs.nixlore.dev>
In-Reply-To: <38073@nixpkgs.nixlore.dev>
References: <38073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38073#issuecomment-377377980
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38073&attempt_id=e3ee3034-d71b-472d-90d4-6942837e3243)

The following builds were skipped because they don't evaluate on x86_64-darwin: lyx

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
