From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] AgdaStdlib: 0.15 -> 0.16
Date: Mon, 06 Aug 2018 15:07:12 +0000
Message-ID: <44550.c410740787@nixpkgs.nixlore.dev>
In-Reply-To: <44550@nixpkgs.nixlore.dev>
References: <44550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44550#issuecomment-410740787
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44550&attempt_id=1cac4b06-be7f-4c03-81ff-182b84e12bf7)

The following builds were skipped because they don't evaluate on x86_64-darwin: AgdaStdlib, categories, pretty

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
