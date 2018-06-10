From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tiscamera: Init at 0.9.1
Date: Sun, 10 Jun 2018 21:46:29 +0000
Message-ID: <41738.c396084439@nixpkgs.nixlore.dev>
In-Reply-To: <41738@nixpkgs.nixlore.dev>
References: <41738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41738#issuecomment-396084439
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41738&attempt_id=eca035ac-c64d-4fcd-9910-622cda9ecc8e)

The following builds were skipped because they don't evaluate on x86_64-darwin: tiscamera

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
