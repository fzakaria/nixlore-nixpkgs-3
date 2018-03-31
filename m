From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libevdev: 1.5.8 -> 1.5.9
Date: Sat, 31 Mar 2018 13:45:26 +0000
Message-ID: <38211.c377694150@nixpkgs.nixlore.dev>
In-Reply-To: <38211@nixpkgs.nixlore.dev>
References: <38211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38211#issuecomment-377694150
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38211&attempt_id=42e7bc7c-60f5-435f-9836-f8f58a4741f3)

The following builds were skipped because they don't evaluate on x86_64-darwin: libevdev

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
