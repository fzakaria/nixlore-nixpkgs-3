From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.js_of_ocaml: 3.2.0 -> 3.2.1
Date: Tue, 18 Sep 2018 16:01:37 +0000
Message-ID: <46263.c422451752@nixpkgs.nixlore.dev>
In-Reply-To: <46263@nixpkgs.nixlore.dev>
References: <46263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46263#issuecomment-422451752
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46263&attempt_id=29e809d3-802e-4b3b-8628-8527e6800a55)

The following builds were skipped because they don't evaluate on aarch64-linux: jackline, eff, stog

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
