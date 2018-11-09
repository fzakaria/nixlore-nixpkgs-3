From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krop: 0.5.0 -> 0.5.1
Date: Fri, 09 Nov 2018 19:52:20 +0000
Message-ID: <50058.c437476183@nixpkgs.nixlore.dev>
In-Reply-To: <50058@nixpkgs.nixlore.dev>
References: <50058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50058#issuecomment-437476183
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50058&attempt_id=bc6e52c2-e385-4079-85f5-c1712f6f0ff0)

The following builds were skipped because they don't evaluate on x86_64-darwin: krop

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
