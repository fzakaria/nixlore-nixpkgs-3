From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] greybird: remove license cc-by-nc-sa-30
Date: Mon, 17 Sep 2018 20:38:03 +0000
Message-ID: <46802.c422162374@nixpkgs.nixlore.dev>
In-Reply-To: <46802@nixpkgs.nixlore.dev>
References: <46802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46802#issuecomment-422162374
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46802&attempt_id=c96cc33b-63d6-43b4-95f8-5a397425fe49)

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
