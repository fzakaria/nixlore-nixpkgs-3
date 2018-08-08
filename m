From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openfst: 1.6.8 -> 1.6.9
Date: Wed, 08 Aug 2018 18:45:01 +0000
Message-ID: <44731.c411511183@nixpkgs.nixlore.dev>
In-Reply-To: <44731@nixpkgs.nixlore.dev>
References: <44731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44731#issuecomment-411511183
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44731&attempt_id=1efe8857-ed27-4b8b-8715-b0fe161d5d3d)

The following builds were skipped because they don't evaluate on x86_64-darwin: openfst

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
