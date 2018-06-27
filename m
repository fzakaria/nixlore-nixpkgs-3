From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tvbrowser-bin: init at 4.0.1
Date: Wed, 27 Jun 2018 17:08:04 +0000
Message-ID: <42620.c400759374@nixpkgs.nixlore.dev>
In-Reply-To: <42620@nixpkgs.nixlore.dev>
References: <42620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42620#issuecomment-400759374
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42620&attempt_id=183d2b66-4d0c-4a17-a645-0627ca8e5e9e)

The following builds were skipped because they don't evaluate on x86_64-darwin: tvbrowser-bin

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
