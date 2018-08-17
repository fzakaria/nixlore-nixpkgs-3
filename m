From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cfssl: Add patch for stripping authkey whitespaces
Date: Fri, 17 Aug 2018 11:05:58 +0000
Message-ID: <45226.c413832434@nixpkgs.nixlore.dev>
In-Reply-To: <45226@nixpkgs.nixlore.dev>
References: <45226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45226#issuecomment-413832434
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45226&attempt_id=f02634a9-ad29-41a8-950e-16b44cd530e6)

The following builds were skipped because they don't evaluate on x86_64-darwin: cfssl

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
