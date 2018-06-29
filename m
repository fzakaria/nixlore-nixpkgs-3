From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] streamlink: 0.13.0 -> 0.14.2
Date: Fri, 29 Jun 2018 20:24:10 +0000
Message-ID: <42625.c401464442@nixpkgs.nixlore.dev>
In-Reply-To: <42625@nixpkgs.nixlore.dev>
References: <42625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42625#issuecomment-401464442
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42625&attempt_id=5c08e3ca-7998-47dd-99e3-803d7af28b71)

The following builds were skipped because they don't evaluate on x86_64-darwin: streamlink

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
