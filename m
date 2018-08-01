From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brakeman: init at 4.3.1
Date: Wed, 01 Aug 2018 13:07:11 +0000
Message-ID: <44294.c409568091@nixpkgs.nixlore.dev>
In-Reply-To: <44294@nixpkgs.nixlore.dev>
References: <44294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44294#issuecomment-409568091
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44294&attempt_id=1b027948-50e6-4164-88fb-4389b062a7e4)

The following builds were skipped because they don't evaluate on x86_64-linux: brakeman

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
