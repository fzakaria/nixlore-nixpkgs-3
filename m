From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lazarus: 1.8.2 -> 1.8.4
Date: Sat, 26 May 2018 21:18:18 +0000
Message-ID: <41114.c392288717@nixpkgs.nixlore.dev>
In-Reply-To: <41114@nixpkgs.nixlore.dev>
References: <41114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41114#issuecomment-392288717
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41114&attempt_id=e6cde923-0e57-4e26-8b5b-6324e4b6d093)

The following builds were skipped because they don't evaluate on x86_64-darwin: lazarus

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
