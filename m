From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] thunderbird, thunderbird-bin: 52.8.0 -> 52.9.0 [Critical security fixes]
Date: Wed, 04 Jul 2018 17:13:02 +0000
Message-ID: <43012.c402529008@nixpkgs.nixlore.dev>
In-Reply-To: <43012@nixpkgs.nixlore.dev>
References: <43012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43012#issuecomment-402529008
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43012&attempt_id=d0a479a6-423b-45c2-8b03-e2454507568a)

The following builds were skipped because they don't evaluate on x86_64-darwin: thunderbird

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
