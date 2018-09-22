From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.luadbi: 0.5 -> 0.6
Date: Sat, 22 Sep 2018 19:57:58 +0000
Message-ID: <47156.c423769258@nixpkgs.nixlore.dev>
In-Reply-To: <47156@nixpkgs.nixlore.dev>
References: <47156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47156#issuecomment-423769258
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47156&attempt_id=6a04dc5b-8786-4cd5-a77d-6480df3a70f6)

The following builds were skipped because they don't evaluate on x86_64-darwin: prosody

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
