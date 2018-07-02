From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dhall-json_1_2_1: Bump dhall dep
Date: Mon, 02 Jul 2018 09:12:55 +0000
Message-ID: <42862.c401726402@nixpkgs.nixlore.dev>
In-Reply-To: <42862@nixpkgs.nixlore.dev>
References: <42862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42862#issuecomment-401726402
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42862&attempt_id=57ca75c8-bf23-4476-8224-e6e4c93ca991)

The following builds were skipped because they don't evaluate on aarch64-linux: haskellPackages.dhall-json_1_2_1

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
