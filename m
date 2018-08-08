From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-linuxbrowser: 0.4.0 -> 0.5.0
Date: Wed, 08 Aug 2018 18:58:44 +0000
Message-ID: <44734.c411515498@nixpkgs.nixlore.dev>
In-Reply-To: <44734@nixpkgs.nixlore.dev>
References: <44734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44734#issuecomment-411515498
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44734&attempt_id=d418f423-b134-46cc-87e5-afea6c4269c2)

The following builds were skipped because they don't evaluate on x86_64-darwin: obs-linuxbrowser

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
