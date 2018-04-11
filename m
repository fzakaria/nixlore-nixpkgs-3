From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alsaOss: 1.0.28 -> 1.1.6
Date: Wed, 11 Apr 2018 10:15:10 +0000
Message-ID: <38749.c380401564@nixpkgs.nixlore.dev>
In-Reply-To: <38749@nixpkgs.nixlore.dev>
References: <38749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38749#issuecomment-380401564
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38749&attempt_id=baaa8ca5-f202-42ba-9479-71595c0a67d1)

The following builds were skipped because they don't evaluate on x86_64-darwin: alsaOss

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
