From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] x2goclient: fix build with qt 5.11
Date: Sun, 24 Jun 2018 19:07:13 +0000
Message-ID: <42382.c399779741@nixpkgs.nixlore.dev>
In-Reply-To: <42382@nixpkgs.nixlore.dev>
References: <42382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42382#issuecomment-399779741
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42382&attempt_id=bbf8914d-cf95-4655-ae6e-967b9a4f48e0)

The following builds were skipped because they don't evaluate on x86_64-darwin: x2goclient

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
