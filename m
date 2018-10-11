From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix `nload` output corrupting a few seconds after starting
Date: Thu, 11 Oct 2018 12:32:34 +0000
Message-ID: <48017.c428937484@nixpkgs.nixlore.dev>
In-Reply-To: <48017@nixpkgs.nixlore.dev>
References: <48017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48017#issuecomment-428937484
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48017&attempt_id=e63b327a-c5ff-4478-91d5-a0fd41150074)

The following builds were skipped because they don't evaluate on x86_64-darwin: nload

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
