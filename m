From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] net_snmp: fix CVE-2018-18065
Date: Tue, 09 Oct 2018 21:28:45 +0000
Message-ID: <48123.c428359187@nixpkgs.nixlore.dev>
In-Reply-To: <48123@nixpkgs.nixlore.dev>
References: <48123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48123#issuecomment-428359187
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48123&attempt_id=12fbcc9c-1ecd-4eff-980e-8e6e19248b44)

The following builds were skipped because they don't evaluate on x86_64-darwin: net_snmp

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
