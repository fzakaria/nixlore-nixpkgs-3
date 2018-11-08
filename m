From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quodlibet: 4.1.0 -> 4.2.0
Date: Thu, 08 Nov 2018 23:20:05 +0000
Message-ID: <49955.c437192510@nixpkgs.nixlore.dev>
In-Reply-To: <49955@nixpkgs.nixlore.dev>
References: <49955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49955#issuecomment-437192510
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49955&attempt_id=03b98b1e-e7de-4465-8da5-d8552cdc6081)

The following builds were skipped because they don't evaluate on x86_64-darwin: quodlibet

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
