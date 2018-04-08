From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clipgrab: 3.6.2 -> 3.6.8
Date: Sun, 08 Apr 2018 02:17:52 +0000
Message-ID: <38587.c379513729@nixpkgs.nixlore.dev>
In-Reply-To: <38587@nixpkgs.nixlore.dev>
References: <38587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38587#issuecomment-379513729
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38587&attempt_id=ad7617b1-bc91-4bbb-bf41-78f716e98dff)

The following builds were skipped because they don't evaluate on x86_64-darwin: clipgrab

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
