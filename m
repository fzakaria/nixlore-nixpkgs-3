From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pidgin-sipe: 1.23.3 -> 1.24.0
Date: Mon, 19 Nov 2018 02:21:44 +0000
Message-ID: <50658.c439752570@nixpkgs.nixlore.dev>
In-Reply-To: <50658@nixpkgs.nixlore.dev>
References: <50658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50658#issuecomment-439752570
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50658&attempt_id=f13f8800-dde3-4cc0-9124-52aa17481acb)

The following builds were skipped because they don't evaluate on x86_64-darwin: pidgin-sipe

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
