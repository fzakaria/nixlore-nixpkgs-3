From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.keepkey: 4.0.0 -> 4.0.2
Date: Wed, 24 Oct 2018 11:27:58 +0000
Message-ID: <48994.c432618557@nixpkgs.nixlore.dev>
In-Reply-To: <48994@nixpkgs.nixlore.dev>
References: <48994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48994#issuecomment-432618557
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48994&attempt_id=0aaf1c24-24d0-4a93-a55f-6d116f3bc43f)

The following builds were skipped because they don't evaluate on x86_64-darwin: python36Packages.keepkey

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
