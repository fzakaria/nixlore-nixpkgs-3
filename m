From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mbuffer: 20171011 -> 20180318
Date: Mon, 26 Mar 2018 01:35:14 +0000
Message-ID: <37830.c376022369@nixpkgs.nixlore.dev>
In-Reply-To: <37830@nixpkgs.nixlore.dev>
References: <37830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37830#issuecomment-376022369
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37830&attempt_id=d277b665-bcb1-4d84-a722-352ef111da1c)

The following builds were skipped because they don't evaluate on x86_64-darwin: mbuffer

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
