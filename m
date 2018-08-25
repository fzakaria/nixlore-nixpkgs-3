From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] futhark: init at 0.6.2
Date: Sat, 25 Aug 2018 13:35:52 +0000
Message-ID: <43865.c415969672@nixpkgs.nixlore.dev>
In-Reply-To: <43865@nixpkgs.nixlore.dev>
References: <43865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43865#issuecomment-415969672
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43865&attempt_id=ca4a4485-aadd-4f21-83f4-16152ac7a789)

The following builds were skipped because they don't evaluate on x86_64-darwin: futhark

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
