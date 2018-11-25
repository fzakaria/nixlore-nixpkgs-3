From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] transcribe: 8.40 -> 8.72
Date: Sun, 25 Nov 2018 08:46:28 +0000
Message-ID: <50337.c441424783@nixpkgs.nixlore.dev>
In-Reply-To: <50337@nixpkgs.nixlore.dev>
References: <50337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50337#issuecomment-441424783
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50337&attempt_id=4d5fb391-51e4-4c93-af11-52a8fd5f986f)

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
