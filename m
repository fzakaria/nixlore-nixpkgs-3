From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oidentd: 2.2.2 -> 2.3.1
Date: Sun, 04 Nov 2018 18:02:03 +0000
Message-ID: <49631.c435691575@nixpkgs.nixlore.dev>
In-Reply-To: <49631@nixpkgs.nixlore.dev>
References: <49631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49631#issuecomment-435691575
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49631&attempt_id=42479bda-9924-4a30-b3cb-23207e4918a1)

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
