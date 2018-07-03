From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stellarium: 0.18.0 -> 0.18.1
Date: Tue, 03 Jul 2018 22:04:40 +0000
Message-ID: <42949.c402305482@nixpkgs.nixlore.dev>
In-Reply-To: <42949@nixpkgs.nixlore.dev>
References: <42949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42949#issuecomment-402305482
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42949&attempt_id=d087258b-61fb-4c81-ad8c-39c40e992fa4)

The following builds were skipped because they don't evaluate on x86_64-darwin: stellarium

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
