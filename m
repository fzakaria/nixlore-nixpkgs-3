From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yabause: 0.9.14 -> 0.9.15
Date: Sat, 08 Sep 2018 07:38:55 +0000
Message-ID: <46353.c419620646@nixpkgs.nixlore.dev>
In-Reply-To: <46353@nixpkgs.nixlore.dev>
References: <46353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46353#issuecomment-419620646
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46353&attempt_id=77271f25-7b93-43a9-84c6-c0d77e6fe59e)

The following builds were skipped because they don't evaluate on x86_64-darwin: yabause

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
