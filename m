From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] couchdb2: 2.1.2 -> 2.2.0
Date: Tue, 21 Aug 2018 18:02:16 +0000
Message-ID: <45246.c414767010@nixpkgs.nixlore.dev>
In-Reply-To: <45246@nixpkgs.nixlore.dev>
References: <45246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45246#issuecomment-414767010
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45246&attempt_id=9189a051-9461-4bb8-98e0-63a5c6ab9779)

The following builds were skipped because they don't evaluate on aarch64-linux: couchdb2, spidermonkey_1_8_5

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
