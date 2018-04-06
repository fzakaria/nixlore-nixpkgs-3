From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] innoextract: support extraction of multi-file archives
Date: Fri, 06 Apr 2018 10:23:10 +0000
Message-ID: <33999.c379213028@nixpkgs.nixlore.dev>
In-Reply-To: <33999@nixpkgs.nixlore.dev>
References: <33999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33999#issuecomment-379213028
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.33999&attempt_id=84b7c0f1-586f-49f3-a904-cc6ca9272b0d)

The following builds were skipped because they don't evaluate on x86_64-darwin: innoextract

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
