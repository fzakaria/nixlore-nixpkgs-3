From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmuxp: 1.4.0 -> 1.4.2
Date: Wed, 03 Oct 2018 09:20:13 +0000
Message-ID: <47726.c426567900@nixpkgs.nixlore.dev>
In-Reply-To: <47726@nixpkgs.nixlore.dev>
References: <47726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47726#issuecomment-426567900
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47726&attempt_id=f027d0e0-be71-43fe-a47c-9fed42850fe1)

The following builds were skipped because they don't evaluate on x86_64-darwin: tmuxp

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
