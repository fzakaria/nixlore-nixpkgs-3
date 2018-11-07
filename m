From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oidentd: 2.2.2 -> 2.3.1
Date: Wed, 07 Nov 2018 13:02:44 +0000
Message-ID: <49631.c436615644@nixpkgs.nixlore.dev>
In-Reply-To: <49631@nixpkgs.nixlore.dev>
References: <49631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49631#issuecomment-436615644
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49631&attempt_id=16a3e04a-a7f3-4cc7-ad8d-fc5d3cb0e7f9)

The following builds were skipped because they don't evaluate on x86_64-darwin: oidentd

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
