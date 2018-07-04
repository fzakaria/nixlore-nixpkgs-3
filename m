From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] acpica-tools: 20180531 -> 20180629
Date: Wed, 04 Jul 2018 22:09:28 +0000
Message-ID: <43039.c402565570@nixpkgs.nixlore.dev>
In-Reply-To: <43039@nixpkgs.nixlore.dev>
References: <43039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43039#issuecomment-402565570
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43039&attempt_id=50aaae70-485a-45da-adec-4605af0465c3)

The following builds were skipped because they don't evaluate on x86_64-darwin: acpica-tools

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
