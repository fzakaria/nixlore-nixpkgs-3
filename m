From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plymouth: 0.9.3 -> 0.9.4
Date: Tue, 06 Nov 2018 06:40:19 +0000
Message-ID: <49816.c436147016@nixpkgs.nixlore.dev>
In-Reply-To: <49816@nixpkgs.nixlore.dev>
References: <49816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49816#issuecomment-436147016
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49816&attempt_id=845e8403-3ff0-4b92-9ed3-d4e90da98f0a)

The following builds were skipped because they don't evaluate on x86_64-darwin: plymouth

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
