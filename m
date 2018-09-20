From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sg3_utils: 1.42 -> 1.44
Date: Thu, 20 Sep 2018 11:39:34 +0000
Message-ID: <46962.c423151662@nixpkgs.nixlore.dev>
In-Reply-To: <46962@nixpkgs.nixlore.dev>
References: <46962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46962#issuecomment-423151662
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46962&attempt_id=e38b3c75-2efe-4acb-8c0c-516b5a8087ba)

The following builds were skipped because they don't evaluate on x86_64-darwin: sg3_utils

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
