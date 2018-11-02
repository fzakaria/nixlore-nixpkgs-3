From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] upgrade kicad 5.0.0 -> 5.0.1
Date: Fri, 02 Nov 2018 01:55:38 +0000
Message-ID: <49561.c435246096@nixpkgs.nixlore.dev>
In-Reply-To: <49561@nixpkgs.nixlore.dev>
References: <49561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49561#issuecomment-435246096
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49561&attempt_id=2484abc4-1835-402f-80b1-b97817c5a103)

The following builds were skipped because they don't evaluate on x86_64-darwin: kicad

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
