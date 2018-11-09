From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adoptopenjdk-openj9-bin: 11 -> 11.0.1 [Critical security fixes]
Date: Fri, 09 Nov 2018 09:25:30 +0000
Message-ID: <49689.c437300926@nixpkgs.nixlore.dev>
In-Reply-To: <49689@nixpkgs.nixlore.dev>
References: <49689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49689#issuecomment-437300926
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49689&attempt_id=aa4e151c-05dc-4bf0-bbda-17bec3d1cd51)

The following builds were skipped because they don't evaluate on aarch64-linux: adoptopenjdk-jre-openj9-bin-11, adoptopenjdk-openj9-bin-11

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
