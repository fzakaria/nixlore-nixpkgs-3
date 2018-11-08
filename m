From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smcroute: 2.4.2 -> 2.4.3
Date: Thu, 08 Nov 2018 20:58:44 +0000
Message-ID: <49942.c437153447@nixpkgs.nixlore.dev>
In-Reply-To: <49942@nixpkgs.nixlore.dev>
References: <49942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49942#issuecomment-437153447
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49942&attempt_id=1dd7feb8-d94a-4133-9688-8d5574cabbc1)

The following builds were skipped because they don't evaluate on x86_64-darwin: smcroute

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
