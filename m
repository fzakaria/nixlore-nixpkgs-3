From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zerotierone: 1.2.10 -> 1.2.12
Date: Wed, 08 Aug 2018 04:09:31 +0000
Message-ID: <44664.c411278332@nixpkgs.nixlore.dev>
In-Reply-To: <44664@nixpkgs.nixlore.dev>
References: <44664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44664#issuecomment-411278332
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44664&attempt_id=abe2b4cb-eae3-4063-b6d8-b30e76af8b2d)

The following builds were skipped because they don't evaluate on x86_64-darwin: zerotierone

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
