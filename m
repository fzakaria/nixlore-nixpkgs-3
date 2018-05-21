From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ddcutil: 0.8.6 -> 0.9.0
Date: Mon, 21 May 2018 03:43:53 +0000
Message-ID: <40864.c390545313@nixpkgs.nixlore.dev>
In-Reply-To: <40864@nixpkgs.nixlore.dev>
References: <40864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40864#issuecomment-390545313
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40864&attempt_id=6184f225-ebd2-455c-a22f-9d26c837b54a)

The following builds were skipped because they don't evaluate on x86_64-darwin: ddcutil

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
