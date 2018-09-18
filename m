From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] greybird: remove license cc-by-nc-sa-30
Date: Tue, 18 Sep 2018 11:29:31 +0000
Message-ID: <46802.c422357133@nixpkgs.nixlore.dev>
In-Reply-To: <46802@nixpkgs.nixlore.dev>
References: <46802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46802#issuecomment-422357133
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46802&attempt_id=52a59ffa-f8a7-4a94-af4e-237e48da4341)

The following builds were skipped because they don't evaluate on x86_64-darwin: greybird

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
