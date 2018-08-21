From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.mattermost-api: skip check
Date: Tue, 21 Aug 2018 00:44:12 +0000
Message-ID: <45053.c414510993@nixpkgs.nixlore.dev>
In-Reply-To: <45053@nixpkgs.nixlore.dev>
References: <45053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45053#issuecomment-414510993
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45053&attempt_id=24deeead-8350-4db2-92e6-a3a775f2b151)

The following builds were skipped because they don't evaluate on aarch64-linux: haskellPackages.mattermost-api

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
