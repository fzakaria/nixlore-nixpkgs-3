From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] now-cli: 11.5.2 -> 12.1.3
Date: Mon, 19 Nov 2018 09:36:49 +0000
Message-ID: <50693.c439829228@nixpkgs.nixlore.dev>
In-Reply-To: <50693@nixpkgs.nixlore.dev>
References: <50693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50693#issuecomment-439829228
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50693&attempt_id=ee4b1872-5c54-4c20-a548-a4ba617d4617)

The following builds were skipped because they don't evaluate on x86_64-darwin: now-cli

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
