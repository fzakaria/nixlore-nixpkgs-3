From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ddccontrol: 0.4.2 -> 0.4.4
Date: Wed, 19 Sep 2018 07:22:31 +0000
Message-ID: <46868.c422687135@nixpkgs.nixlore.dev>
In-Reply-To: <46868@nixpkgs.nixlore.dev>
References: <46868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46868#issuecomment-422687135
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46868&attempt_id=c10f4b8c-fd0a-47b1-bf68-a28372430750)

The following builds were skipped because they don't evaluate on x86_64-darwin: ddccontrol

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
