From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbytesize: 1.3 -> 1.4
Date: Wed, 08 Aug 2018 20:07:35 +0000
Message-ID: <44750.c411535208@nixpkgs.nixlore.dev>
In-Reply-To: <44750@nixpkgs.nixlore.dev>
References: <44750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44750#issuecomment-411535208
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44750&attempt_id=6cfc9fa2-bb32-4a8e-844c-509a8d904a56)

The following builds were skipped because they don't evaluate on x86_64-darwin: libbytesize

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
