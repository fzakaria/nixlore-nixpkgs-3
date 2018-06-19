From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vips: 8.6.3 -> 8.6.4
Date: Tue, 19 Jun 2018 04:31:33 +0000
Message-ID: <42201.c398271123@nixpkgs.nixlore.dev>
In-Reply-To: <42201@nixpkgs.nixlore.dev>
References: <42201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42201#issuecomment-398271123
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42201&attempt_id=3d75e569-c28f-4eb7-ad5a-fef57a6fc79a)

The following builds were skipped because they don't evaluate on x86_64-darwin: vips

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
