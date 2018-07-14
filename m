From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mlt: 6.8.0 -> 6.10.0
Date: Sat, 14 Jul 2018 19:28:01 +0000
Message-ID: <43331.c405044641@nixpkgs.nixlore.dev>
In-Reply-To: <43331@nixpkgs.nixlore.dev>
References: <43331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43331#issuecomment-405044641
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43331&attempt_id=7d014bb6-3c03-4dd7-94e4-9de25cad4fbe)

The following builds were skipped because they don't evaluate on x86_64-darwin: shotcut

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
