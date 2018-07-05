From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mxt-app: 1.27 -> 1.28
Date: Thu, 05 Jul 2018 21:50:51 +0000
Message-ID: <42974.c402863363@nixpkgs.nixlore.dev>
In-Reply-To: <42974@nixpkgs.nixlore.dev>
References: <42974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42974#issuecomment-402863363
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42974&attempt_id=1c48b7b7-2c13-4581-a729-0c9c257bc8f4)

The following builds were skipped because they don't evaluate on x86_64-darwin: mxt-app

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
