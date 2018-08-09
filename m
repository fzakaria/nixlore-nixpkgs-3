From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cutelyst: 2.4.1 -> 2.5.1
Date: Thu, 09 Aug 2018 01:45:44 +0000
Message-ID: <44790.c411610456@nixpkgs.nixlore.dev>
In-Reply-To: <44790@nixpkgs.nixlore.dev>
References: <44790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44790#issuecomment-411610456
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44790&attempt_id=d3f755fb-6009-461b-84c4-7b1315b7f8ac)

The following builds were skipped because they don't evaluate on x86_64-darwin: cutelyst

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
