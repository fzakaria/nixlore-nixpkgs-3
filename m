From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] conan: 1.5.1 -> 1.5.2
Date: Wed, 11 Jul 2018 13:34:58 +0000
Message-ID: <43354.c404171263@nixpkgs.nixlore.dev>
In-Reply-To: <43354@nixpkgs.nixlore.dev>
References: <43354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43354#issuecomment-404171263
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43354&attempt_id=dbcb9331-612d-424c-bd9f-2c4fcc542488)

The following builds were skipped because they don't evaluate on x86_64-darwin: conan

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
