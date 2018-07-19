From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] argyllcms: 2.0.0 -> 2.0.1
Date: Thu, 19 Jul 2018 00:47:01 +0000
Message-ID: <43790.c406118263@nixpkgs.nixlore.dev>
In-Reply-To: <43790@nixpkgs.nixlore.dev>
References: <43790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43790#issuecomment-406118263
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43790&attempt_id=3b9b6855-167b-40b4-8204-1fb870d7d50f)

The following builds were skipped because they don't evaluate on x86_64-darwin: argyllcms

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
