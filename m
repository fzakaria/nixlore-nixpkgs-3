From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qtcreator: enable on aarch64 and armv7
Date: Sat, 18 Aug 2018 20:16:29 +0000
Message-ID: <45312.c414083746@nixpkgs.nixlore.dev>
In-Reply-To: <45312@nixpkgs.nixlore.dev>
References: <45312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45312#issuecomment-414083746
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45312&attempt_id=d2ab1777-b1f9-4cfb-96ca-2fe2826c0db2)

The following builds were skipped because they don't evaluate on x86_64-darwin: qtcreator

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
