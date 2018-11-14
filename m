From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] transcribe: 8.40 -> 8.72
Date: Wed, 14 Nov 2018 01:33:37 +0000
Message-ID: <50337.c438504428@nixpkgs.nixlore.dev>
In-Reply-To: <50337@nixpkgs.nixlore.dev>
References: <50337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50337#issuecomment-438504428
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50337&attempt_id=abb9ae95-d571-4cf1-892b-b40f4578e80e)

The following builds were skipped because they don't evaluate on x86_64-linux: transcribe

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
