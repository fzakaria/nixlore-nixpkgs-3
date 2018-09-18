From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openxpki: fix build, use current python3Packages
Date: Tue, 18 Sep 2018 20:19:45 +0000
Message-ID: <46860.c422538105@nixpkgs.nixlore.dev>
In-Reply-To: <46860@nixpkgs.nixlore.dev>
References: <46860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46860#issuecomment-422538105
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46860&attempt_id=50d97c58-6f75-4f3a-bdad-988bdb76accb)

The following builds were skipped because they don't evaluate on x86_64-darwin: openxpki

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
