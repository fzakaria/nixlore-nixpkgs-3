From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postman: 5.5.3 -> 6.1.4
Date: Mon, 30 Jul 2018 14:29:28 +0000
Message-ID: <44052.c408883477@nixpkgs.nixlore.dev>
In-Reply-To: <44052@nixpkgs.nixlore.dev>
References: <44052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44052#issuecomment-408883477
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44052&attempt_id=139b7cc2-e263-4993-b74a-abfc553d4a22)

The following builds were skipped because they don't evaluate on x86_64-darwin: postman

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
