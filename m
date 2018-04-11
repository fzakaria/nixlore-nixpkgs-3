From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] handbrake: move FDK codec to optional choice
Date: Wed, 11 Apr 2018 22:46:34 +0000
Message-ID: <38809.c380619558@nixpkgs.nixlore.dev>
In-Reply-To: <38809@nixpkgs.nixlore.dev>
References: <38809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38809#issuecomment-380619558
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38809&attempt_id=3f5b364f-789f-4f12-b845-842ba2f21835)

The following builds were skipped because they don't evaluate on x86_64-darwin: handbrake

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
