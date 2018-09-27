From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] psmisc: 23.1 -> 23.2
Date: Thu, 27 Sep 2018 02:15:18 +0000
Message-ID: <46977.c424933963@nixpkgs.nixlore.dev>
In-Reply-To: <46977@nixpkgs.nixlore.dev>
References: <46977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46977#issuecomment-424933963
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46977&attempt_id=b38a7a51-46ed-4cbd-a3d5-a2070cb4ab0e)

The following builds were skipped because they don't evaluate on x86_64-darwin: psmisc

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
