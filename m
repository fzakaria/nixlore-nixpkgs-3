From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libivykis: 0.42.1 -> 0.42.2
Date: Sun, 08 Jul 2018 21:57:29 +0000
Message-ID: <42991.c403320309@nixpkgs.nixlore.dev>
In-Reply-To: <42991@nixpkgs.nixlore.dev>
References: <42991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42991#issuecomment-403320309
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42991&attempt_id=a6941204-51e9-46f4-9c99-42c78845cce2)

The following builds were skipped because they don't evaluate on x86_64-darwin: syslogng

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
