From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnash: remove gstreamer support
Date: Fri, 16 Nov 2018 23:15:36 +0000
Message-ID: <50481.c439557554@nixpkgs.nixlore.dev>
In-Reply-To: <50481@nixpkgs.nixlore.dev>
References: <50481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50481#issuecomment-439557554
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50481&attempt_id=28e3fed8-8719-4c70-8e63-2699aaf5e07f)

The following builds were skipped because they don't evaluate on x86_64-darwin: gnash

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
