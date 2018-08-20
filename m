From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tilix: 1.8.1 -> 1.8.3
Date: Mon, 20 Aug 2018 13:11:15 +0000
Message-ID: <45379.c414311261@nixpkgs.nixlore.dev>
In-Reply-To: <45379@nixpkgs.nixlore.dev>
References: <45379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45379#issuecomment-414311261
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45379&attempt_id=153e9433-ead8-4c43-83a7-bf6ca4e53cf8)

The following builds were skipped because they don't evaluate on aarch64-linux: tilix

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
