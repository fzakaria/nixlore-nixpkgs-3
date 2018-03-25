From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spice: 0.13.3 -> 0.14.0
Date: Sun, 25 Mar 2018 23:49:37 +0000
Message-ID: <37813.c376013680@nixpkgs.nixlore.dev>
In-Reply-To: <37813@nixpkgs.nixlore.dev>
References: <37813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37813#issuecomment-376013680
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37813&attempt_id=a5260a35-1788-4bee-b06a-62a9609f4894)

The following builds were skipped because they don't evaluate on x86_64-darwin: spice

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
