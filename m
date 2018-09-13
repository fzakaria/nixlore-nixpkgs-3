From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] charles: 4.2.6 -> 4.2.7
Date: Thu, 13 Sep 2018 22:40:54 +0000
Message-ID: <46631.c421175240@nixpkgs.nixlore.dev>
In-Reply-To: <46631@nixpkgs.nixlore.dev>
References: <46631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46631#issuecomment-421175240
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46631&attempt_id=8cefbb37-06e1-4fc5-8f14-4d04a57246cb)

The following builds were skipped because they don't evaluate on x86_64-linux: charles

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
