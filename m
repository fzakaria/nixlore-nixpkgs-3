From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elfutils: 0.172 -> 0.173
Date: Wed, 04 Jul 2018 21:15:37 +0000
Message-ID: <43031.c402560399@nixpkgs.nixlore.dev>
In-Reply-To: <43031@nixpkgs.nixlore.dev>
References: <43031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43031#issuecomment-402560399
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43031&attempt_id=d55a89d7-c09c-4aba-a619-82608cd1a721)

The following builds were skipped because they don't evaluate on x86_64-darwin: elfutils

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
