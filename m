From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glava: 1.5.1 -> 1.5.5
Date: Thu, 11 Oct 2018 09:55:40 +0000
Message-ID: <48086.c428895004@nixpkgs.nixlore.dev>
In-Reply-To: <48086@nixpkgs.nixlore.dev>
References: <48086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48086#issuecomment-428895004
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48086&attempt_id=bb148d96-b81b-4a43-b5cd-691177ace853)

The following builds were skipped because they don't evaluate on x86_64-darwin: glava

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
