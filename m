From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Enable using klaus with uwsgi
Date: Thu, 14 Jun 2018 06:16:18 +0000
Message-ID: <41968.c397183417@nixpkgs.nixlore.dev>
In-Reply-To: <41968@nixpkgs.nixlore.dev>
References: <41968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41968#issuecomment-397183417
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41968&attempt_id=2c224211-f7a0-4c6b-9411-fc40bef02fe8)

The following builds were skipped because they don't evaluate on x86_64-darwin: klaus

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
