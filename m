From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] insomnia: 5.15.0 -> 5.16.0
Date: Thu, 26 Apr 2018 11:39:30 +0000
Message-ID: <39542.c384609363@nixpkgs.nixlore.dev>
In-Reply-To: <39542@nixpkgs.nixlore.dev>
References: <39542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39542#issuecomment-384609363
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39542&attempt_id=48ab600c-55c1-46eb-9b45-9c481487b9cf)

The following builds were skipped because they don't evaluate on aarch64-linux: insomnia

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
