From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluez: 5.49 -> 5.50
Date: Wed, 06 Jun 2018 14:34:28 +0000
Message-ID: <41583.c395090615@nixpkgs.nixlore.dev>
In-Reply-To: <41583@nixpkgs.nixlore.dev>
References: <41583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41583#issuecomment-395090615
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41583&attempt_id=3edf1bd7-ca63-4c65-afff-3d89826385bf)

The following builds were skipped because they don't evaluate on x86_64-darwin: bluez

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
