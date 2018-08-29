From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluejeans: init at 1.36.9, retire bjnplugin
Date: Wed, 29 Aug 2018 17:51:23 +0000
Message-ID: <45760.c417044623@nixpkgs.nixlore.dev>
In-Reply-To: <45760@nixpkgs.nixlore.dev>
References: <45760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45760#issuecomment-417044623
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45760&attempt_id=12baaf2a-b4b1-4a06-9341-e1b445b46aab)

The following builds were skipped because they don't evaluate on x86_64-darwin: bluejeans

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
