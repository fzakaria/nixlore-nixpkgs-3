From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] synapse: 0.2.99.3 -> 0.2.99.4
Date: Tue, 10 Apr 2018 19:32:54 +0000
Message-ID: <38699.c380220565@nixpkgs.nixlore.dev>
In-Reply-To: <38699@nixpkgs.nixlore.dev>
References: <38699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38699#issuecomment-380220565
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38699&attempt_id=177f15b6-7a63-4ed8-abf7-64dece675ca3)

The following builds were skipped because they don't evaluate on x86_64-darwin: synapse

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
