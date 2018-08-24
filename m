From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flatpak-builder: 0.99.3 -> 1.0.0
Date: Fri, 24 Aug 2018 17:31:35 +0000
Message-ID: <45593.c415828021@nixpkgs.nixlore.dev>
In-Reply-To: <45593@nixpkgs.nixlore.dev>
References: <45593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45593#issuecomment-415828021
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45593&attempt_id=6125aeeb-6f68-4b83-bae8-8dbdcf8e0525)

The following builds were skipped because they don't evaluate on x86_64-darwin: flatpak-builder

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
