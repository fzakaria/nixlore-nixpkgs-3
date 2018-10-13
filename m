From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vulkan-{headers,loader}: lock revs, update sha256 after bump
Date: Sat, 13 Oct 2018 18:16:13 +0000
Message-ID: <48329.c429563660@nixpkgs.nixlore.dev>
In-Reply-To: <48329@nixpkgs.nixlore.dev>
References: <48329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48329#issuecomment-429563660
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48329&attempt_id=1d602b24-aabb-4555-ac16-1e59de8cbfbe)

The following builds were skipped because they don't evaluate on x86_64-darwin: vulkan-headers, vulkan-loader

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
