From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cocoapods: init at 1.3.1
Date: Sat, 21 Apr 2018 19:35:14 +0000
Message-ID: <32583.c383323852@nixpkgs.nixlore.dev>
In-Reply-To: <32583@nixpkgs.nixlore.dev>
References: <32583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32583#issuecomment-383323852
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.32583&attempt_id=d0af3e20-3eae-42ac-a4c3-62cabef29b15)

The following builds were skipped because they don't evaluate on aarch64-linux: cocoapods

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
