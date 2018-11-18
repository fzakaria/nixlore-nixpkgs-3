From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tome4: 1.5.5 -> 1.5.10
Date: Sun, 18 Nov 2018 20:10:39 +0000
Message-ID: <50547.c439721821@nixpkgs.nixlore.dev>
In-Reply-To: <50547@nixpkgs.nixlore.dev>
References: <50547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50547#issuecomment-439721821
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50547&attempt_id=6380504b-e318-4f24-a8d1-3bb8b3144830)

The following builds were skipped because they don't evaluate on x86_64-darwin: tome4

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
