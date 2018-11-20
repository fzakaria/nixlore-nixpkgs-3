From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] acpid: 2.0.30 -> 2.0.31
Date: Tue, 20 Nov 2018 02:18:18 +0000
Message-ID: <50815.c440112512@nixpkgs.nixlore.dev>
In-Reply-To: <50815@nixpkgs.nixlore.dev>
References: <50815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50815#issuecomment-440112512
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50815&attempt_id=2163d829-85a7-4181-a7a1-45cb088256ab)

The following builds were skipped because they don't evaluate on x86_64-darwin: acpid

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
