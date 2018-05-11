From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wesnoth: 1.14.0 -> 1.14.1
Date: Fri, 11 May 2018 05:00:53 +0000
Message-ID: <40314.c388260208@nixpkgs.nixlore.dev>
In-Reply-To: <40314@nixpkgs.nixlore.dev>
References: <40314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40314#issuecomment-388260208
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40314&attempt_id=269993a1-c113-4ddc-8a3d-8ca8ed80464c)

The following builds were skipped because they don't evaluate on x86_64-darwin: wesnoth

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
