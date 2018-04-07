From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iproute: 4.15.0 -> 4.16.0
Date: Sat, 07 Apr 2018 20:33:07 +0000
Message-ID: <38556.c379497287@nixpkgs.nixlore.dev>
In-Reply-To: <38556@nixpkgs.nixlore.dev>
References: <38556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38556#issuecomment-379497287
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38556&attempt_id=8ec8e938-6ef8-42a6-be21-33d505876a70)

The following builds were skipped because they don't evaluate on x86_64-darwin: iproute

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
