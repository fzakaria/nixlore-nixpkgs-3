From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osrm-backend: 5.16.3 -> 5.16.4
Date: Sat, 31 Mar 2018 08:05:20 +0000
Message-ID: <38191.c377675293@nixpkgs.nixlore.dev>
In-Reply-To: <38191@nixpkgs.nixlore.dev>
References: <38191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38191#issuecomment-377675293
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38191&attempt_id=6a6ff9fb-f164-4e44-9f68-a02ade66f1e8)

The following builds were skipped because they don't evaluate on x86_64-darwin: osrm-backend

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
