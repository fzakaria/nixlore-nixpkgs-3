From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flacon: 4.1.0 -> 5.0.0
Date: Sat, 10 Nov 2018 03:47:44 +0000
Message-ID: <50114.c437555715@nixpkgs.nixlore.dev>
In-Reply-To: <50114@nixpkgs.nixlore.dev>
References: <50114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50114#issuecomment-437555715
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50114&attempt_id=a999aefe-6ed7-4239-96a1-c64e9f4f6bbd)

The following builds were skipped because they don't evaluate on x86_64-darwin: flacon

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
