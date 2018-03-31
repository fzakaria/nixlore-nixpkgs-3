From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] palemoon: 27.8.0 -> 27.8.3
Date: Sat, 31 Mar 2018 07:35:41 +0000
Message-ID: <38189.c377673723@nixpkgs.nixlore.dev>
In-Reply-To: <38189@nixpkgs.nixlore.dev>
References: <38189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38189#issuecomment-377673723
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38189&attempt_id=0d775504-8a6e-4924-af2c-eb1599144ce9)

The following builds were skipped because they don't evaluate on x86_64-darwin: palemoon

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
