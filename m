From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thunderbolt: cleanup
Date: Tue, 30 Oct 2018 22:49:37 +0000
Message-ID: <49495.c434498143@nixpkgs.nixlore.dev>
In-Reply-To: <49495@nixpkgs.nixlore.dev>
References: <49495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49495#issuecomment-434498143
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49495&attempt_id=e22e9c36-a3b2-4884-81cb-5214518186c0)

The following builds were skipped because they don't evaluate on x86_64-darwin: thunderbolt

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
