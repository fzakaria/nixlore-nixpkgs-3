From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hashcat: 4.1.0 -> 4.2.1
Date: Wed, 08 Aug 2018 23:28:31 +0000
Message-ID: <44775.c411586267@nixpkgs.nixlore.dev>
In-Reply-To: <44775@nixpkgs.nixlore.dev>
References: <44775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44775#issuecomment-411586267
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44775&attempt_id=4f4ccd95-78e3-4fb0-b083-6db50c893a1a)

The following builds were skipped because they don't evaluate on x86_64-darwin: hashcat

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
