From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] featherpad: init at 0.9.1
Date: Fri, 26 Oct 2018 16:34:18 +0000
Message-ID: <48868.c433468123@nixpkgs.nixlore.dev>
In-Reply-To: <48868@nixpkgs.nixlore.dev>
References: <48868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48868#issuecomment-433468123
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48868&attempt_id=8e292170-6147-4302-b504-c4a641bbaa85)

The following builds were skipped because they don't evaluate on x86_64-darwin: featherpad

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
