From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vips: 8.6.4 -> 8.6.5
Date: Sun, 12 Aug 2018 23:48:58 +0000
Message-ID: <44683.c412380083@nixpkgs.nixlore.dev>
In-Reply-To: <44683@nixpkgs.nixlore.dev>
References: <44683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44683#issuecomment-412380083
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44683&attempt_id=1f2c4c03-1964-46c4-a0b3-4cb4ce3c6286)

The following builds were skipped because they don't evaluate on x86_64-darwin: nip2, vips, photoflow

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
