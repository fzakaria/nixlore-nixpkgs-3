From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liblcf: 0.5.3 -> 0.5.4
Date: Fri, 09 Nov 2018 20:36:25 +0000
Message-ID: <50061.c437487641@nixpkgs.nixlore.dev>
In-Reply-To: <50061@nixpkgs.nixlore.dev>
References: <50061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50061#issuecomment-437487641
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50061&attempt_id=68cfb601-76ad-426a-b5a2-395cbbd74e96)

The following builds were skipped because they don't evaluate on x86_64-darwin: easyrpg-player

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
