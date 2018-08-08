From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] remmina: 1.2.30.1 -> 1.2.31.2
Date: Wed, 08 Aug 2018 09:24:13 +0000
Message-ID: <44694.c411344032@nixpkgs.nixlore.dev>
In-Reply-To: <44694@nixpkgs.nixlore.dev>
References: <44694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44694#issuecomment-411344032
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44694&attempt_id=87485a5c-3fcb-4b6b-8ba9-6e0a56f6b5ea)

The following builds were skipped because they don't evaluate on x86_64-darwin: remmina

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
