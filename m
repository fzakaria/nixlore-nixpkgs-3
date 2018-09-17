From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krakenx: 0.0.1 -> 0.0.3
Date: Mon, 17 Sep 2018 22:38:11 +0000
Message-ID: <46808.c422194684@nixpkgs.nixlore.dev>
In-Reply-To: <46808@nixpkgs.nixlore.dev>
References: <46808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46808#issuecomment-422194684
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46808&attempt_id=140f7020-3f3b-42fe-a5f0-1878528f9b29)

The following builds were skipped because they don't evaluate on x86_64-darwin: krakenx

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
