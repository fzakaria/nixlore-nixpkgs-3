From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ethtool: 4.18 -> 4.19
Date: Sat, 10 Nov 2018 04:03:14 +0000
Message-ID: <50117.c437556359@nixpkgs.nixlore.dev>
In-Reply-To: <50117@nixpkgs.nixlore.dev>
References: <50117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50117#issuecomment-437556359
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50117&attempt_id=d3a5ce21-7ecf-4f34-adc3-5311ec31b2a5)

The following builds were skipped because they don't evaluate on x86_64-darwin: ethtool

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
