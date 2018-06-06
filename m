From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bibutils: 6.2 -> 6.3
Date: Wed, 06 Jun 2018 13:29:25 +0000
Message-ID: <41579.c395068487@nixpkgs.nixlore.dev>
In-Reply-To: <41579@nixpkgs.nixlore.dev>
References: <41579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41579#issuecomment-395068487
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41579&attempt_id=697cd92f-d49e-49e2-ac84-bf08ec6929cf)

The following builds were skipped because they don't evaluate on x86_64-darwin: bibutils

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
