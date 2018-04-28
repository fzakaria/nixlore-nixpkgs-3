From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] .version: don't read from `.version` and deduplicate `.version-suffix` references
Date: Sat, 28 Apr 2018 12:38:44 +0000
Message-ID: <39416.c385172419@nixpkgs.nixlore.dev>
In-Reply-To: <39416@nixpkgs.nixlore.dev>
References: <39416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39416#issuecomment-385172419
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39416&attempt_id=9235615e-40ef-45b0-bc22-c98dbf41d809)

The following builds were skipped because they don't evaluate on aarch64-linux: osquery

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
