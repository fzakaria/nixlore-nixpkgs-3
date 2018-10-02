From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cozy-audiobooks: init at 0.6.3
Date: Tue, 02 Oct 2018 00:14:12 +0000
Message-ID: <47631.c426104805@nixpkgs.nixlore.dev>
In-Reply-To: <47631@nixpkgs.nixlore.dev>
References: <47631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47631#issuecomment-426104805
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47631&attempt_id=f0f0d622-8caf-4cb9-939e-dd114548139d)

The following builds were skipped because they don't evaluate on x86_64-darwin: cozy-audiobooks

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
