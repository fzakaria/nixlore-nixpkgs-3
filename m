From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lightdm-mini-greeter: 0.3.3 -> 0.3.4
Date: Sat, 03 Nov 2018 16:19:56 +0000
Message-ID: <49655.c435600480@nixpkgs.nixlore.dev>
In-Reply-To: <49655@nixpkgs.nixlore.dev>
References: <49655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49655#issuecomment-435600480
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49655&attempt_id=a0c86966-f6f7-4bb0-afca-7025bf683a82)

The following builds were skipped because they don't evaluate on x86_64-darwin: lightdm-mini-greeter

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
