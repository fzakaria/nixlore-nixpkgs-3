From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clipster: 2.0.0 -> 2.0.1
Date: Fri, 17 Aug 2018 11:14:10 +0000
Message-ID: <45240.c413834069@nixpkgs.nixlore.dev>
In-Reply-To: <45240@nixpkgs.nixlore.dev>
References: <45240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45240#issuecomment-413834069
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45240&attempt_id=7cb28c3a-bc09-4754-af35-70c3005d9764)

The following builds were skipped because they don't evaluate on x86_64-darwin: clipster

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
