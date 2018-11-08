From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tgt: 1.0.73 -> 1.0.74
Date: Thu, 08 Nov 2018 19:14:30 +0000
Message-ID: <49932.c437121122@nixpkgs.nixlore.dev>
In-Reply-To: <49932@nixpkgs.nixlore.dev>
References: <49932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49932#issuecomment-437121122
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49932&attempt_id=e73afe24-5d98-4f71-bca7-b93973bcc465)

The following builds were skipped because they don't evaluate on x86_64-darwin: tgt

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
