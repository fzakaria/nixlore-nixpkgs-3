From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] streamlink: 0.12.1 -> 0.13.0
Date: Sun, 24 Jun 2018 21:23:52 +0000
Message-ID: <42336.c399788707@nixpkgs.nixlore.dev>
In-Reply-To: <42336@nixpkgs.nixlore.dev>
References: <42336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42336#issuecomment-399788707
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42336&attempt_id=21829c9c-d819-4a5c-b832-72e068670c32)

The following builds were skipped because they don't evaluate on x86_64-darwin: streamlink

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
