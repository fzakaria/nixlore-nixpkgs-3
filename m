From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgis: 2.4.4 -> 2.4.5
Date: Thu, 20 Sep 2018 13:56:42 +0000
Message-ID: <46979.c423192932@nixpkgs.nixlore.dev>
In-Reply-To: <46979@nixpkgs.nixlore.dev>
References: <46979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46979#issuecomment-423192932
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46979&attempt_id=1ccc4a58-acc0-44c0-85e7-ffdfebe39616)

The following builds were skipped because they don't evaluate on x86_64-darwin: postgis

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
