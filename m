From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nbd: 3.14 -> 3.17
Date: Sun, 24 Jun 2018 19:37:31 +0000
Message-ID: <42466.c399781765@nixpkgs.nixlore.dev>
In-Reply-To: <42466@nixpkgs.nixlore.dev>
References: <42466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42466#issuecomment-399781765
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42466&attempt_id=f2be3551-60cc-4812-a47f-f52f70bb2fe7)

The following builds were skipped because they don't evaluate on x86_64-darwin: nbd

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
