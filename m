From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd-cryptsetup-generator: cryptsetup belongs to buildInputs
Date: Wed, 29 Aug 2018 16:08:43 +0000
Message-ID: <45754.c417009714@nixpkgs.nixlore.dev>
In-Reply-To: <45754@nixpkgs.nixlore.dev>
References: <45754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45754#issuecomment-417009714
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45754&attempt_id=ada51ac9-0596-40a0-8e56-feadef636032)

The following builds were skipped because they don't evaluate on x86_64-darwin: systemd-cryptsetup-generator

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
