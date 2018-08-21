From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] couchdb2: 2.1.2 -> 2.2.0
Date: Tue, 21 Aug 2018 18:02:17 +0000
Message-ID: <45246.c414767016@nixpkgs.nixlore.dev>
In-Reply-To: <45246@nixpkgs.nixlore.dev>
References: <45246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45246#issuecomment-414767016
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45246&attempt_id=fa627a21-fc77-4fae-82b0-b7a9bc5e1129)

The following builds were skipped because they don't evaluate on x86_64-darwin: couchdb2, spidermonkey_1_8_5

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
