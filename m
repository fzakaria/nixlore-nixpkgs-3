From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pinentry_mac: enable xcbuild on darwin
Date: Thu, 12 Apr 2018 22:22:47 +0000
Message-ID: <38876.c380962416@nixpkgs.nixlore.dev>
In-Reply-To: <38876@nixpkgs.nixlore.dev>
References: <38876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38876#issuecomment-380962416
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38876&attempt_id=f4b31e99-e877-44cc-befe-cc5ab99ac5f0)

The following builds were skipped because they don't evaluate on x86_64-linux: pinentry_mac

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
