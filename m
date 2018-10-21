From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plex: include Plex Commercial Skipper binary
Date: Sun, 21 Oct 2018 04:03:46 +0000
Message-ID: <48767.c431637118@nixpkgs.nixlore.dev>
In-Reply-To: <48767@nixpkgs.nixlore.dev>
References: <48767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48767#issuecomment-431637118
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48767&attempt_id=5d57edc1-0066-4248-b75a-d7fdc1ceb636)

The following builds were skipped because they don't evaluate on aarch64-linux: plex

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
