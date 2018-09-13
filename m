From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brlaser: cleanup and mark linux only
Date: Thu, 13 Sep 2018 19:47:11 +0000
Message-ID: <46622.c421130086@nixpkgs.nixlore.dev>
In-Reply-To: <46622@nixpkgs.nixlore.dev>
References: <46622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46622#issuecomment-421130086
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46622&attempt_id=42423ebe-2d2a-4f80-b0a4-da90f8b60177)

The following builds were skipped because they don't evaluate on x86_64-darwin: brlaser

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
