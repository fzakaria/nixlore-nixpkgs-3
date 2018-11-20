From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cni-plugins: 0.7.3 -> 0.7.4
Date: Tue, 20 Nov 2018 20:39:52 +0000
Message-ID: <50790.c440421680@nixpkgs.nixlore.dev>
In-Reply-To: <50790@nixpkgs.nixlore.dev>
References: <50790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50790#issuecomment-440421680
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50790&attempt_id=ef5e7b63-3744-4ee2-9a1b-8683b5d5815e)

The following builds were skipped because they don't evaluate on x86_64-darwin: cni-plugins

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
