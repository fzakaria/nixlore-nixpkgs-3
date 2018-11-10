From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] acpica-tools: 20180927 -> 20181031
Date: Sat, 10 Nov 2018 11:41:17 +0000
Message-ID: <50162.c437578046@nixpkgs.nixlore.dev>
In-Reply-To: <50162@nixpkgs.nixlore.dev>
References: <50162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50162#issuecomment-437578046
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50162&attempt_id=e42a301b-0ac4-47dc-b33e-41820033e6ac)

The following builds were skipped because they don't evaluate on x86_64-darwin: acpica-tools

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
