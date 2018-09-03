From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hdaps-gl: init at 0.0.5
Date: Mon, 03 Sep 2018 22:27:43 +0000
Message-ID: <45986.c418200144@nixpkgs.nixlore.dev>
In-Reply-To: <45986@nixpkgs.nixlore.dev>
References: <45986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45986#issuecomment-418200144
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45986&attempt_id=4b65d619-b05e-4528-839e-e996f61241cb)

The following builds were skipped because they don't evaluate on x86_64-darwin: hdaps-gl

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
