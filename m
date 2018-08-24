From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nwjs-sdk: init at 0.33.4
Date: Fri, 24 Aug 2018 16:08:44 +0000
Message-ID: <45320.c415806117@nixpkgs.nixlore.dev>
In-Reply-To: <45320@nixpkgs.nixlore.dev>
References: <45320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45320#issuecomment-415806117
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45320&attempt_id=950a6882-02af-40ca-89bb-fe8bf93ac11f)

The following builds were skipped because they don't evaluate on x86_64-darwin: nwjs, nwjs-sdk

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
