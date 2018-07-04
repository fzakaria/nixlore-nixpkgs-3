From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] p4v: update sha256
Date: Wed, 04 Jul 2018 13:39:37 +0000
Message-ID: <43010.c402482318@nixpkgs.nixlore.dev>
In-Reply-To: <43010@nixpkgs.nixlore.dev>
References: <43010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43010#issuecomment-402482318
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43010&attempt_id=21a7af13-91d4-4e3a-98fc-b4bfe0705376)

The following builds were skipped because they don't evaluate on x86_64-linux: p4v

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
