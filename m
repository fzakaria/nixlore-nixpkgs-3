From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iproute: 4.15.0 -> 4.16.0
Date: Sat, 07 Apr 2018 16:29:28 +0000
Message-ID: <38556.c379481897@nixpkgs.nixlore.dev>
In-Reply-To: <38556@nixpkgs.nixlore.dev>
References: <38556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38556#issuecomment-379481897
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38556&attempt_id=99cf57c7-fbc9-4a00-8f64-742c0bfef182)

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
