From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alfred: 2018.0 -> 2018.1
Date: Mon, 07 May 2018 12:47:06 +0000
Message-ID: <40118.c387053441@nixpkgs.nixlore.dev>
In-Reply-To: <40118@nixpkgs.nixlore.dev>
References: <40118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40118#issuecomment-387053441
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40118&attempt_id=1cd13b91-a8e1-48c4-b376-3c1eabb0cd5b)

The following builds were skipped because they don't evaluate on x86_64-darwin: alfred

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
